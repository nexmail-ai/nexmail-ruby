# frozen_string_literal: true

module Nexmail
  module Tickets
    class Client
      # @param client [Nexmail::Internal::Http::RawClient]
      #
      # @return [void]
      def initialize(client:)
        @client = client
      end

      # Every ticket for this brand, newest first, whatever its state. Ordered by creation so an offset walk is stable
      # while work moves underneath it.
      #
      # **Required scope:** `templates:read`
      #
      # Returns a `Nexmail::Internal::OffsetItemIterator` that yields each `Nexmail::Types::Ticket` in the `data` field
      # of every page, requesting pages as they are needed. Call `pages` on it to get each page as a
      # `Nexmail::Types::TicketList`, including its other fields.
      #
      # No request is sent by this call. The first page is requested when you start iterating (or call
      # `load_first_page`), so an API error is raised by the loop (or by `load_first_page`), not by this call.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :client_id
      # @option params [Integer, nil] :limit
      # @option params [Integer, nil] :offset
      # @option params [String, nil] :external_id
      #
      # @example
      #   client.tickets.list(client_id: "clientId")
      #
      # @return [Nexmail::Internal::OffsetItemIterator]
      def list(request_options: {}, **params)
        params = Nexmail::Internal::Types::Utils.normalize_keys(params)
        query_params = {}
        query_params["limit"] = params[:limit] if params.key?(:limit)
        query_params["offset"] = params[:offset] if params.key?(:offset)
        query_params["externalId"] = params[:external_id] if params.key?(:external_id)

        Nexmail::Internal::OffsetItemIterator.new(
          initial_page: query_params["offset"],
          item_field: :data,
          has_next_field: :has_more,
          step: true
        ) do |next_page|
          query_params["offset"] = next_page
          request = Nexmail::Internal::JSON::Request.new(
            base_url: request_options[:base_url],
            method: "GET",
            path: "api/v1/public/brands/#{URI.encode_uri_component(params[:client_id].to_s)}/tickets",
            query: query_params,
            request_options: request_options
          )
          begin
            response = @client.send(request)
          rescue Net::HTTPRequestTimeout
            raise Nexmail::Errors::TimeoutError
          end
          code = response.code.to_i
          if code.between?(200, 299)
            parsed_response = (response.body.to_s.empty? ? nil : Nexmail::Types::TicketList.load(response.body))
            [parsed_response, response]
          else
            error_class = Nexmail::Errors::ResponseError.subclass_for_code(code)
            raise error_class.new(response.body, code: code, headers: response.to_hash)
          end
        end
      end

      # Opens a production ticket from a brief and returns its id immediately. Production starts straight away; a
      # NexMail lead reviews the result and publishes it to you, and the ticket.* webhooks announce each move. Email and
      # section tickets can be commissioned here. Name, subject and preview text are optional: supply them to control
      # them, omit them and they are written for you. Send abTest to have the email go out as an A/B test, which needs
      # an email platform that can run one and a contracted engagement. Commissioned work is covered by the brand Base
      # or White Glove plan rather than by the monthly email allowance, and a brand may have ten open tickets (queued,
      # in production or in review) at once.
      #
      # **Required scope:** `templates:write`
      # **Rate limit:** This endpoint is expensive to serve and is metered more tightly than ordinary reads and writes.
      # The budget is shared across every key in your organization. Read the `X-RateLimit-*` response headers for your
      # current allowance.
      #
      # @param request_options [Hash]
      # @param params [Nexmail::Tickets::Types::CreateTicket]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :client_id
      #
      # @example
      #   client.tickets.create(
      #     client_id: "clientId",
      #     prompt: "prompt"
      #   )
      #
      # @return [Nexmail::Types::TicketCreatedResponse]
      def create(request_options: {}, **params)
        params = Nexmail::Internal::Types::Utils.normalize_keys(params)
        request_data = Nexmail::Tickets::Types::CreateTicket.new(params).to_h
        non_body_param_names = %w[clientId]
        body = request_data.except(*non_body_param_names)

        request = Nexmail::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "api/v1/public/brands/#{URI.encode_uri_component(params[:client_id].to_s)}/tickets",
          body: body,
          request_options: request_options,
          max_retries: 0
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nexmail::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : Nexmail::Types::TicketCreatedResponse.load(response.body))
        else
          error_class = Nexmail::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # The state of one commission. `templateId` is null until a lead publishes the design, and a non-null value is the
      # signal that GET /templates/{templateId} will answer for it. On an A/B test, `abTest` describes what is being
      # tested and `variants` lists the versions you can fetch, under the same rule.
      #
      # **Required scope:** `templates:read`
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :client_id
      # @option params [String] :ticket_id
      #
      # @example
      #   client.tickets.get(
      #     client_id: "clientId",
      #     ticket_id: "ticketId"
      #   )
      #
      # @return [Nexmail::Types::TicketResponse]
      def get(request_options: {}, **params)
        params = Nexmail::Internal::Types::Utils.normalize_keys(params)
        request = Nexmail::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "api/v1/public/brands/#{URI.encode_uri_component(params[:client_id].to_s)}/tickets/#{URI.encode_uri_component(params[:ticket_id].to_s)}",
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nexmail::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : Nexmail::Types::TicketResponse.load(response.body))
        else
          error_class = Nexmail::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # Moves the send date (and optionally the time) of an email that carries one. The same rules as the nexmail
      # calendar apply: a date in the past is refused, and a date inside the production lead time is accepted. For a
      # ticket already `scheduled` in your sending platform, `moveAtPlatform` says whether the campaign there moves too;
      # without it the request answers 409 so you can ask. Moving the campaign is supported for Klaviyo; other platforms
      # answer 409 and the time is changed there by hand. A ticket that has been sent, delivered or cancelled cannot be
      # moved.
      #
      # **Required scope:** `templates:write`
      #
      # @param request_options [Hash]
      # @param params [Nexmail::Tickets::Types::TicketUpdate]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :client_id
      # @option params [String] :ticket_id
      #
      # @example
      #   client.tickets.update(
      #     client_id: "clientId",
      #     ticket_id: "ticketId",
      #     send_date: "2026-11-24"
      #   )
      #
      # @return [Nexmail::Types::TicketResponse]
      def update(request_options: {}, **params)
        params = Nexmail::Internal::Types::Utils.normalize_keys(params)
        request_data = Nexmail::Tickets::Types::TicketUpdate.new(params).to_h
        non_body_param_names = %w[clientId ticketId]
        body = request_data.except(*non_body_param_names)

        request = Nexmail::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "PATCH",
          path: "api/v1/public/brands/#{URI.encode_uri_component(params[:client_id].to_s)}/tickets/#{URI.encode_uri_component(params[:ticket_id].to_s)}",
          body: body,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nexmail::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : Nexmail::Types::TicketResponse.load(response.body))
        else
          error_class = Nexmail::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # Opens a revision round: the design goes back into production and comes back to you changed. Only valid while the
      # ticket is `in_review` -- a ticket in any other state answers 409, because there is nothing you have been shown
      # to revise. Rounds are unlimited. To influence work that is still being built, use direction instead.
      #
      # **Required scope:** `templates:write`
      # **Rate limit:** This endpoint is expensive to serve and is metered more tightly than ordinary reads and writes.
      # The budget is shared across every key in your organization. Read the `X-RateLimit-*` response headers for your
      # current allowance.
      #
      # @param request_options [Hash]
      # @param params [Nexmail::Tickets::Types::TicketRevision]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :client_id
      # @option params [String] :ticket_id
      #
      # @example
      #   client.tickets.request_revision(
      #     client_id: "clientId",
      #     ticket_id: "ticketId",
      #     prompt: "prompt"
      #   )
      #
      # @return [Nexmail::Types::TicketResponse]
      def request_revision(request_options: {}, **params)
        params = Nexmail::Internal::Types::Utils.normalize_keys(params)
        request_data = Nexmail::Tickets::Types::TicketRevision.new(params).to_h
        non_body_param_names = %w[clientId ticketId]
        body = request_data.except(*non_body_param_names)

        request = Nexmail::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "api/v1/public/brands/#{URI.encode_uri_component(params[:client_id].to_s)}/tickets/#{URI.encode_uri_component(params[:ticket_id].to_s)}/revisions",
          body: body,
          request_options: request_options,
          max_retries: 0
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nexmail::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : Nexmail::Types::TicketResponse.load(response.body))
        else
          error_class = Nexmail::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # Pushes a note into the live production session and restarts it against the note. This is not a revision round:
      # nothing counts against your allowance, no round opens, and it applies to work still being built rather than to a
      # design you have been shown. Use it to correct or add to the brief while the ticket is `queued` or
      # `in_production`; any other status answers 409, and once the design reaches you, revisions is the endpoint that
      # applies.
      #
      # **Required scope:** `templates:write`
      #
      # @param request_options [Hash]
      # @param params [Nexmail::Tickets::Types::TicketDirection]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :client_id
      # @option params [String] :ticket_id
      #
      # @example
      #   client.tickets.steer(
      #     client_id: "clientId",
      #     ticket_id: "ticketId",
      #     note: "note"
      #   )
      #
      # @return [Nexmail::Types::TicketResponse]
      def steer(request_options: {}, **params)
        params = Nexmail::Internal::Types::Utils.normalize_keys(params)
        request_data = Nexmail::Tickets::Types::TicketDirection.new(params).to_h
        non_body_param_names = %w[clientId ticketId]
        body = request_data.except(*non_body_param_names)

        request = Nexmail::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "api/v1/public/brands/#{URI.encode_uri_component(params[:client_id].to_s)}/tickets/#{URI.encode_uri_component(params[:ticket_id].to_s)}/direction",
          body: body,
          request_options: request_options,
          max_retries: 0
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nexmail::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : Nexmail::Types::TicketResponse.load(response.body))
        else
          error_class = Nexmail::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # Says yes to the design you have been shown: open comment threads are closed, the approval is recorded, and the
      # design is released. Where the ticket carries a send date and the brand has auto-scheduling on, releasing it
      # pushes the campaign to your ESP and the ticket becomes `scheduled`. An email commissioned through this API
      # carries no send date, so there is nothing to schedule: approval hands the design over and the ticket becomes
      # `delivered`, which also frees its place under the open-ticket limit. Scheduling it is a separate act on your
      # side. Only valid while the ticket is `in_review`; anything else answers 409.
      #
      # **Required scope:** `templates:write`
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :client_id
      # @option params [String] :ticket_id
      #
      # @example
      #   client.tickets.approve(
      #     client_id: "clientId",
      #     ticket_id: "ticketId"
      #   )
      #
      # @return [Nexmail::Types::TicketResponse]
      def approve(request_options: {}, **params)
        params = Nexmail::Internal::Types::Utils.normalize_keys(params)
        request = Nexmail::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "api/v1/public/brands/#{URI.encode_uri_component(params[:client_id].to_s)}/tickets/#{URI.encode_uri_component(params[:ticket_id].to_s)}/approve",
          request_options: request_options,
          max_retries: 0
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nexmail::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : Nexmail::Types::TicketResponse.load(response.body))
        else
          error_class = Nexmail::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # Cancels a ticket at any point before it is scheduled, sent or delivered, frees its open-ticket slot, and removes
      # it from the calendar. By default the design is also archived out of My Emails when it has never been exported or
      # used elsewhere; pass `archiveTemplate: false` to keep it, or `true` to answer 400 rather than keep it.
      # Cancelling an already cancelled ticket is a no-op. Sent or delivered work answers 400. A `scheduled` ticket
      # answers 400 while its campaign is still scheduled in your sending platform; we never unschedule it there for
      # you. Once you stop the campaign there, the ticket returns to `in_review` on its own and can be cancelled. A
      # design that went to your platform counts as exported, so cancelling keeps it rather than archiving it.
      #
      # **Required scope:** `templates:write`
      #
      # @param request_options [Hash]
      # @param params [Nexmail::Tickets::Types::TicketCancel]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :client_id
      # @option params [String] :ticket_id
      #
      # @example
      #   client.tickets.cancel(
      #     client_id: "clientId",
      #     ticket_id: "ticketId"
      #   )
      #
      # @return [Nexmail::Types::TicketResponse]
      def cancel(request_options: {}, **params)
        params = Nexmail::Internal::Types::Utils.normalize_keys(params)
        request_data = Nexmail::Tickets::Types::TicketCancel.new(params).to_h
        non_body_param_names = %w[clientId ticketId]
        body = request_data.except(*non_body_param_names)

        request = Nexmail::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "api/v1/public/brands/#{URI.encode_uri_component(params[:client_id].to_s)}/tickets/#{URI.encode_uri_component(params[:ticket_id].to_s)}/cancel",
          body: body,
          request_options: request_options,
          max_retries: 0
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nexmail::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : Nexmail::Types::TicketResponse.load(response.body))
        else
          error_class = Nexmail::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end
    end
  end
end
