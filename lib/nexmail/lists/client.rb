# frozen_string_literal: true

module Nexmail
  module Lists
    class Client
      # @param client [Nexmail::Internal::Http::RawClient]
      #
      # @return [void]
      def initialize(client:)
        @client = client
      end

      # Lists the brand sends to through nexmail, by name, with their subscribed member counts. Requires the brand to
      # send through nexmail: 403 NATIVE_SENDING_DISABLED when the organization does not, 404 when the brand has no
      # sending domain set up.
      #
      # **Required scope:** `lists:read`
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :client_id
      #
      # @example
      #   client.lists.list(client_id: "clientId")
      #
      # @return [Nexmail::Types::ListsResponse]
      def list(request_options: {}, **params)
        params = Nexmail::Internal::Types::Utils.normalize_keys(params)
        request = Nexmail::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "api/v1/public/brands/#{URI.encode_uri_component(params[:client_id].to_s)}/lists",
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nexmail::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : Nexmail::Types::ListsResponse.load(response.body))
        else
          error_class = Nexmail::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # Creates a list by name, optionally with double opt-in. A new list is open to browser signup forms unless
      # openToForms is false. Names are unique per brand, case-insensitive: a live list with the name comes back as it
      # is, with created false and its settings unchanged (so a retry is safe). 409 when the name belongs to a list that
      # was deleted. Requires the brand to send through nexmail: 403 NATIVE_SENDING_DISABLED when the organization does
      # not, 404 when the brand has no sending domain set up.
      #
      # **Required scope:** `lists:write`
      #
      # @param request_options [Hash]
      # @param params [Nexmail::Lists::Types::CreateList]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :client_id
      #
      # @example
      #   client.lists.create(
      #     client_id: "clientId",
      #     name: "name"
      #   )
      #
      # @return [Nexmail::Types::CreateListResponse]
      def create(request_options: {}, **params)
        params = Nexmail::Internal::Types::Utils.normalize_keys(params)
        request_data = Nexmail::Lists::Types::CreateList.new(params).to_h
        non_body_param_names = %w[clientId]
        body = request_data.except(*non_body_param_names)

        request = Nexmail::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "api/v1/public/brands/#{URI.encode_uri_component(params[:client_id].to_s)}/lists",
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
          (response.body.to_s.empty? ? nil : Nexmail::Types::CreateListResponse.load(response.body))
        else
          error_class = Nexmail::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # Creates or updates the profile like POST /profiles, then subscribes it with a consent record. Single opt-in
      # lists subscribe the person at once. Double opt-in lists (the list's setting in nexmail) record the person as
      # pending and send them a confirmation email; they are subscribed, and the list's flows start, only when they
      # confirm. A repeat call within 24 hours sends no second email, and an unconfirmed signup expires after 7 days.
      # There is no way to skip confirmation over the API: imports with existing consent go through the dashboard. A
      # person who unsubscribed is subscribed again only through this call, which is a new consent and is recorded as
      # one; it also lifts their unsubscribe from the brand. Suppressions for hard bounces, spam complaints and manual
      # or imported suppressions are never lifted: the membership is recorded and suppressed comes back true (on a
      # double opt-in list, no confirmation email is sent). already_subscribed means nothing changed and no consent
      # record was written. Requires the brand to send through nexmail: 403 NATIVE_SENDING_DISABLED when the
      # organization does not, 404 when the brand has no sending domain set up.
      #
      # **Required scope:** `lists:write`
      #
      # @param request_options [Hash]
      # @param params [Nexmail::Lists::Types::Subscribe]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :client_id
      # @option params [String] :list_id
      #
      # @example
      #   client.lists.subscribe(
      #     client_id: "clientId",
      #     list_id: "listId",
      #     email: "email",
      #     consent: {
      #       source: "source"
      #     }
      #   )
      #
      # @return [Nexmail::Types::SubscribeResponse]
      def subscribe(request_options: {}, **params)
        params = Nexmail::Internal::Types::Utils.normalize_keys(params)
        request_data = Nexmail::Lists::Types::Subscribe.new(params).to_h
        non_body_param_names = %w[clientId listId]
        body = request_data.except(*non_body_param_names)

        request = Nexmail::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "api/v1/public/brands/#{URI.encode_uri_component(params[:client_id].to_s)}/lists/#{URI.encode_uri_component(params[:list_id].to_s)}/subscribe",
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
          (response.body.to_s.empty? ? nil : Nexmail::Types::SubscribeResponse.load(response.body))
        else
          error_class = Nexmail::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # The single subscribe, for up to 100 people in one call, each with a result of their own in request order. The
      # list's opt-in setting applies to everyone (pending and a confirmation email on a double opt-in list; there is no
      # skip). Idempotent per person: someone already subscribed comes back already_subscribed with nothing written, and
      # a pending person is not emailed again within 24 hours, so a retried call is safe. An address given twice is
      # handled once. A person whose profile cannot be written (properties past the per-profile bounds) comes back
      # failed, and the others are still subscribed. Each person may carry their own consent proof; the call's consent
      # applies to the rest. Requires the brand to send through nexmail: 403 NATIVE_SENDING_DISABLED when the
      # organization does not, 404 when the brand has no sending domain set up.
      #
      # **Required scope:** `lists:write`
      # **Rate limit:** This endpoint is expensive to serve and is metered more tightly than ordinary reads and writes.
      # The budget is shared across every key in your organization. Read the `X-RateLimit-*` response headers for your
      # current allowance.
      #
      # @param request_options [Hash]
      # @param params [Nexmail::Lists::Types::BulkSubscribe]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :client_id
      # @option params [String] :list_id
      #
      # @example
      #   client.lists.subscribe_bulk(
      #     client_id: "clientId",
      #     list_id: "listId",
      #     profiles: [{
      #       email: "email"
      #     }],
      #     consent: {
      #       source: "source"
      #     }
      #   )
      #
      # @return [Nexmail::Types::BulkSubscribeResponse]
      def subscribe_bulk(request_options: {}, **params)
        params = Nexmail::Internal::Types::Utils.normalize_keys(params)
        request_data = Nexmail::Lists::Types::BulkSubscribe.new(params).to_h
        non_body_param_names = %w[clientId listId]
        body = request_data.except(*non_body_param_names)

        request = Nexmail::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "api/v1/public/brands/#{URI.encode_uri_component(params[:client_id].to_s)}/lists/#{URI.encode_uri_component(params[:list_id].to_s)}/subscribe/bulk",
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
          (response.body.to_s.empty? ? nil : Nexmail::Types::BulkSubscribeResponse.load(response.body))
        else
          error_class = Nexmail::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # Members of the list with their status (subscribed, pending or unsubscribed), oldest first, a page at a time:
      # pass the response's nextCursor as cursor for the next page. Members who join during paging appear on a later
      # page. Requires the brand to send through nexmail: 403 NATIVE_SENDING_DISABLED when the organization does not,
      # 404 when the brand has no sending domain set up.
      #
      # **Required scope:** `lists:read`
      #
      # Returns a `Nexmail::Internal::CursorItemIterator` that yields each `Nexmail::Types::ListMember` in the `members`
      # field of every page, requesting pages as they are needed. Call `pages` on it to get each page as a
      # `Nexmail::Types::ListMembersResponse`, including its other fields.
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
      # @option params [String] :list_id
      # @option params [Nexmail::Types::MemberStatus, nil] :status
      # @option params [String, nil] :cursor
      # @option params [Integer, nil] :limit
      #
      # @example
      #   client.lists.members(
      #     client_id: "clientId",
      #     list_id: "listId"
      #   )
      #
      # @return [Nexmail::Internal::CursorItemIterator]
      def members(request_options: {}, **params)
        params = Nexmail::Internal::Types::Utils.normalize_keys(params)
        query_params = {}
        query_params["status"] = params[:status] if params.key?(:status)
        query_params["cursor"] = params[:cursor] if params.key?(:cursor)
        query_params["limit"] = params[:limit] if params.key?(:limit)

        Nexmail::Internal::CursorItemIterator.new(
          cursor_field: %i[data next_cursor],
          item_field: %i[data members],
          initial_cursor: query_params["cursor"]
        ) do |next_cursor|
          query_params["cursor"] = next_cursor
          request = Nexmail::Internal::JSON::Request.new(
            base_url: request_options[:base_url],
            method: "GET",
            path: "api/v1/public/brands/#{URI.encode_uri_component(params[:client_id].to_s)}/lists/#{URI.encode_uri_component(params[:list_id].to_s)}/members",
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
            parsed_response = (response.body.to_s.empty? ? nil : Nexmail::Types::ListMembersResponse.load(response.body))
            [parsed_response, response]
          else
            error_class = Nexmail::Errors::ResponseError.subclass_for_code(code)
            raise error_class.new(response.body, code: code, headers: response.to_hash)
          end
        end
      end

      # Removes every profile of the brand with this email (case-insensitive) from the list, with a consent record per
      # change. Other lists and the brand-wide email consent are unchanged. not_subscribed means nothing changed.
      # Requires the brand to send through nexmail: 403 NATIVE_SENDING_DISABLED when the organization does not, 404 when
      # the brand has no sending domain set up.
      #
      # **Required scope:** `lists:write`
      #
      # @param request_options [Hash]
      # @param params [Nexmail::Lists::Types::Unsubscribe]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :client_id
      # @option params [String] :list_id
      #
      # @example
      #   client.lists.unsubscribe(
      #     client_id: "clientId",
      #     list_id: "listId",
      #     email: "email"
      #   )
      #
      # @return [Nexmail::Types::UnsubscribeResponse]
      def unsubscribe(request_options: {}, **params)
        params = Nexmail::Internal::Types::Utils.normalize_keys(params)
        request_data = Nexmail::Lists::Types::Unsubscribe.new(params).to_h
        non_body_param_names = %w[clientId listId]
        body = request_data.except(*non_body_param_names)

        request = Nexmail::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "api/v1/public/brands/#{URI.encode_uri_component(params[:client_id].to_s)}/lists/#{URI.encode_uri_component(params[:list_id].to_s)}/unsubscribe",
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
          (response.body.to_s.empty? ? nil : Nexmail::Types::UnsubscribeResponse.load(response.body))
        else
          error_class = Nexmail::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end
    end
  end
end
