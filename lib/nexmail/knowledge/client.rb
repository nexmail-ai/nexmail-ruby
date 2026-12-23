# frozen_string_literal: true

module Nexmail
  module Knowledge
    class Client
      # @param client [Nexmail::Internal::Http::RawClient]
      #
      # @return [void]
      def initialize(client:)
        @client = client
      end

      # **Required scope:** `brands:read`
      #
      # Returns a `Nexmail::Internal::OffsetItemIterator` that yields each `Nexmail::Types::KnowledgeEntry` in the
      # `data` field of every page, requesting pages as they are needed. Call `pages` on it to get each page as a
      # `Nexmail::Types::KnowledgeEntryList`, including its other fields.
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
      # @option params [Nexmail::Knowledge::Types::ListKnowledgeRequestStatus, nil] :status
      # @option params [Nexmail::Knowledge::Types::ListKnowledgeRequestType, nil] :type
      # @option params [String, nil] :search
      # @option params [Integer, nil] :limit
      # @option params [Integer, nil] :offset
      #
      # @example
      #   client.knowledge.list(client_id: "clientId")
      #
      # @return [Nexmail::Internal::OffsetItemIterator]
      def list(request_options: {}, **params)
        params = Nexmail::Internal::Types::Utils.normalize_keys(params)
        query_params = {}
        query_params["status"] = params[:status] if params.key?(:status)
        query_params["type"] = params[:type] if params.key?(:type)
        query_params["search"] = params[:search] if params.key?(:search)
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
            path: "api/v1/public/brands/#{URI.encode_uri_component(params[:client_id].to_s)}/knowledge",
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
            parsed_response = (response.body.to_s.empty? ? nil : Nexmail::Types::KnowledgeEntryList.load(response.body))
            [parsed_response, response]
          else
            error_class = Nexmail::Errors::ResponseError.subclass_for_code(code)
            raise error_class.new(response.body, code: code, headers: response.to_hash)
          end
        end
      end

      # The entry is active immediately and used on the next design, like one added in the app.
      #
      # **Required scope:** `brands:write`
      #
      # @param request_options [Hash]
      # @param params [Nexmail::Knowledge::Types::KnowledgeEntryCreate]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :client_id
      #
      # @example
      #   client.knowledge.create(
      #     client_id: "clientId",
      #     type: "fact",
      #     statement: "statement"
      #   )
      #
      # @return [Nexmail::Types::KnowledgeEntryResponse]
      def create(request_options: {}, **params)
        params = Nexmail::Internal::Types::Utils.normalize_keys(params)
        request_data = Nexmail::Knowledge::Types::KnowledgeEntryCreate.new(params).to_h
        non_body_param_names = %w[clientId]
        body = request_data.except(*non_body_param_names)

        request = Nexmail::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "api/v1/public/brands/#{URI.encode_uri_component(params[:client_id].to_s)}/knowledge",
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
          (response.body.to_s.empty? ? nil : Nexmail::Types::KnowledgeEntryResponse.load(response.body))
        else
          error_class = Nexmail::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # **Required scope:** `brands:read`
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :client_id
      # @option params [String] :entry_id
      #
      # @example
      #   client.knowledge.get(
      #     client_id: "clientId",
      #     entry_id: "entryId"
      #   )
      #
      # @return [Nexmail::Types::KnowledgeEntryResponse]
      def get(request_options: {}, **params)
        params = Nexmail::Internal::Types::Utils.normalize_keys(params)
        request = Nexmail::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "api/v1/public/brands/#{URI.encode_uri_component(params[:client_id].to_s)}/knowledge/#{URI.encode_uri_component(params[:entry_id].to_s)}",
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nexmail::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : Nexmail::Types::KnowledgeEntryResponse.load(response.body))
        else
          error_class = Nexmail::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # **Required scope:** `brands:write`
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :client_id
      # @option params [String] :entry_id
      #
      # @example
      #   client.knowledge.delete(
      #     client_id: "clientId",
      #     entry_id: "entryId"
      #   )
      #
      # @return [Nexmail::Types::DeletedKnowledgeEntryResponse]
      def delete(request_options: {}, **params)
        params = Nexmail::Internal::Types::Utils.normalize_keys(params)
        request = Nexmail::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "DELETE",
          path: "api/v1/public/brands/#{URI.encode_uri_component(params[:client_id].to_s)}/knowledge/#{URI.encode_uri_component(params[:entry_id].to_s)}",
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nexmail::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : Nexmail::Types::DeletedKnowledgeEntryResponse.load(response.body))
        else
          error_class = Nexmail::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # Only the fields you send are changed. tags and channels replace the existing lists.
      #
      # **Required scope:** `brands:write`
      #
      # @param request_options [Hash]
      # @param params [Nexmail::Knowledge::Types::KnowledgeEntryUpdate]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :client_id
      # @option params [String] :entry_id
      #
      # @example
      #   client.knowledge.update(
      #     client_id: "clientId",
      #     entry_id: "entryId"
      #   )
      #
      # @return [Nexmail::Types::KnowledgeEntryResponse]
      def update(request_options: {}, **params)
        params = Nexmail::Internal::Types::Utils.normalize_keys(params)
        request_data = Nexmail::Knowledge::Types::KnowledgeEntryUpdate.new(params).to_h
        non_body_param_names = %w[clientId entryId]
        body = request_data.except(*non_body_param_names)

        request = Nexmail::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "PATCH",
          path: "api/v1/public/brands/#{URI.encode_uri_component(params[:client_id].to_s)}/knowledge/#{URI.encode_uri_component(params[:entry_id].to_s)}",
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
          (response.body.to_s.empty? ? nil : Nexmail::Types::KnowledgeEntryResponse.load(response.body))
        else
          error_class = Nexmail::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end
    end
  end
end
