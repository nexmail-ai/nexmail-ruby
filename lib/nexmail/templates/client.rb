# frozen_string_literal: true

module Nexmail
  module Templates
    class Client
      # @param client [Nexmail::Internal::Http::RawClient]
      #
      # @return [void]
      def initialize(client:)
        @client = client
      end

      # **Required scope:** `templates:read`
      #
      # Returns a `Nexmail::Internal::OffsetItemIterator` that yields each `Nexmail::Types::TemplateSummary` in the
      # `data` field of every page, requesting pages as they are needed. Call `pages` on it to get each page as a
      # `Nexmail::Types::TemplateList`, including its other fields.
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
      #
      # @example
      #   client.templates.list(client_id: "clientId")
      #
      # @return [Nexmail::Internal::OffsetItemIterator]
      def list(request_options: {}, **params)
        params = Nexmail::Internal::Types::Utils.normalize_keys(params)
        query_params = {}
        query_params["limit"] = params[:limit] if params.key?(:limit)
        query_params["offset"] = params[:offset] if params.key?(:offset)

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
            path: "api/v1/public/brands/#{URI.encode_uri_component(params[:client_id].to_s)}/templates",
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
            parsed_response = (response.body.to_s.empty? ? nil : Nexmail::Types::TemplateList.load(response.body))
            [parsed_response, response]
          else
            error_class = Nexmail::Errors::ResponseError.subclass_for_code(code)
            raise error_class.new(response.body, code: code, headers: response.to_hash)
          end
        end
      end

      # Opens a production ticket from your brief and returns its id immediately. An alias of POST
      # /v1/public/brands/{clientId}/tickets, which is the same call under the name that describes it: production starts
      # straight away, a NexMail lead reviews the result and publishes it to you, and the ticket.* webhooks announce
      # each move. templateId in the response is always null here, because a commission has no document until one is
      # built and published to you; the ticket reports it as soon as there is one. generationId is kept as a correlation
      # id and now carries the ticket id, so an integration matching webhooks on it still works. Commissioned work is
      # covered by the brand Base or White Glove plan rather than by the monthly email allowance, and a brand may have
      # ten open tickets (queued, in production or in review) at once.
      #
      # **Required scope:** `templates:write`
      # **Rate limit:** This endpoint is expensive to serve and is metered more tightly than ordinary reads and writes.
      # The budget is shared across every key in your organization. Read the `X-RateLimit-*` response headers for your
      # current allowance.
      #
      # @param request_options [Hash]
      # @param params [Nexmail::Templates::Types::GenerateTemplate]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :client_id
      #
      # @example
      #   client.templates.generate(
      #     client_id: "clientId",
      #     prompt: "prompt"
      #   )
      #
      # @return [Nexmail::Types::GenerationStartedResponse]
      def generate(request_options: {}, **params)
        params = Nexmail::Internal::Types::Utils.normalize_keys(params)
        request_data = Nexmail::Templates::Types::GenerateTemplate.new(params).to_h
        non_body_param_names = %w[clientId]
        body = request_data.except(*non_body_param_names)

        request = Nexmail::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "api/v1/public/brands/#{URI.encode_uri_component(params[:client_id].to_s)}/templates",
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
          (response.body.to_s.empty? ? nil : Nexmail::Types::GenerationStartedResponse.load(response.body))
        else
          error_class = Nexmail::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # Includes the compiled HTML when the template has been compiled.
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
      # @option params [String] :template_id
      #
      # @example
      #   client.templates.get(
      #     client_id: "clientId",
      #     template_id: "templateId"
      #   )
      #
      # @return [Nexmail::Types::TemplateResponse]
      def get(request_options: {}, **params)
        params = Nexmail::Internal::Types::Utils.normalize_keys(params)
        request = Nexmail::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "api/v1/public/brands/#{URI.encode_uri_component(params[:client_id].to_s)}/templates/#{URI.encode_uri_component(params[:template_id].to_s)}",
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nexmail::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : Nexmail::Types::TemplateResponse.load(response.body))
        else
          error_class = Nexmail::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # Removes the design from My Emails and from this API. It is archived rather than erased, the same as deleting it
      # in the app. A design whose ticket is still open or scheduled answers 409: cancel the ticket instead, which
      # archives the design with it when it was never exported. A scheduled ticket can be cancelled once its campaign is
      # stopped in your sending platform, which returns the ticket to review on its own; a design kept by that cancel
      # can then be archived here.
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
      # @option params [String] :template_id
      #
      # @example
      #   client.templates.delete(
      #     client_id: "clientId",
      #     template_id: "templateId"
      #   )
      #
      # @return [Nexmail::Types::DeletedTemplateResponse]
      def delete(request_options: {}, **params)
        params = Nexmail::Internal::Types::Utils.normalize_keys(params)
        request = Nexmail::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "DELETE",
          path: "api/v1/public/brands/#{URI.encode_uri_component(params[:client_id].to_s)}/templates/#{URI.encode_uri_component(params[:template_id].to_s)}",
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nexmail::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : Nexmail::Types::DeletedTemplateResponse.load(response.body))
        else
          error_class = Nexmail::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # Validates a template before sending: links, images, unsubscribe, merge tags, accessibility and more.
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
      # @option params [String] :template_id
      #
      # @example
      #   client.templates.run_preflight(
      #     client_id: "clientId",
      #     template_id: "templateId"
      #   )
      #
      # @return [Nexmail::Types::PreflightResponse]
      def run_preflight(request_options: {}, **params)
        params = Nexmail::Internal::Types::Utils.normalize_keys(params)
        request = Nexmail::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "api/v1/public/brands/#{URI.encode_uri_component(params[:client_id].to_s)}/templates/#{URI.encode_uri_component(params[:template_id].to_s)}/preflight",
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
          (response.body.to_s.empty? ? nil : Nexmail::Types::PreflightResponse.load(response.body))
        else
          error_class = Nexmail::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # Opens a revision round on the commission this template was produced for: the design goes back into production
      # and comes back to you changed. An alias of POST /v1/public/brands/{clientId}/tickets/{ticketId}/revisions,
      # resolved by looking up the ticket behind the template, so it carries that endpoint's rules -- only valid while
      # the ticket is waiting on your review. Rounds are unlimited. A template that was not commissioned through the
      # service has no round to open and answers 400. The prompt is the whole instruction: the other request fields are
      # accepted and ignored, and each says so.
      #
      # **Required scope:** `templates:write`
      # **Rate limit:** This endpoint is expensive to serve and is metered more tightly than ordinary reads and writes.
      # The budget is shared across every key in your organization. Read the `X-RateLimit-*` response headers for your
      # current allowance.
      #
      # @param request_options [Hash]
      # @param params [Nexmail::Templates::Types::EditTemplate]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :client_id
      # @option params [String] :template_id
      #
      # @example
      #   client.templates.edit(
      #     client_id: "clientId",
      #     template_id: "templateId",
      #     prompt: "prompt"
      #   )
      #
      # @return [Nexmail::Types::GenerationStartedResponse]
      def edit(request_options: {}, **params)
        params = Nexmail::Internal::Types::Utils.normalize_keys(params)
        request_data = Nexmail::Templates::Types::EditTemplate.new(params).to_h
        non_body_param_names = %w[clientId templateId]
        body = request_data.except(*non_body_param_names)

        request = Nexmail::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "api/v1/public/brands/#{URI.encode_uri_component(params[:client_id].to_s)}/templates/#{URI.encode_uri_component(params[:template_id].to_s)}/edit",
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
          (response.body.to_s.empty? ? nil : Nexmail::Types::GenerationStartedResponse.load(response.body))
        else
          error_class = Nexmail::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end
    end
  end
end
