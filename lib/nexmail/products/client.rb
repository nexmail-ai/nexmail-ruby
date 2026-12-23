# frozen_string_literal: true

module Nexmail
  module Products
    class Client
      # @param client [Nexmail::Internal::Http::RawClient]
      #
      # @return [void]
      def initialize(client:)
        @client = client
      end

      # Without q, returns the catalog newest-first. With q, runs semantic search over the catalog falling back to
      # keyword matching, ranked by relevance.
      #
      # **Required scope:** `products:read`
      #
      # Returns a `Nexmail::Internal::OffsetItemIterator` that yields each `Nexmail::Types::Product` in the `data` field
      # of every page, requesting pages as they are needed. Call `pages` on it to get each page as a
      # `Nexmail::Types::ProductList`, including its other fields.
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
      # @option params [String, nil] :q
      # @option params [Integer, nil] :limit
      # @option params [Integer, nil] :offset
      #
      # @example
      #   client.products.list(client_id: "clientId")
      #
      # @return [Nexmail::Internal::OffsetItemIterator]
      def list(request_options: {}, **params)
        params = Nexmail::Internal::Types::Utils.normalize_keys(params)
        query_params = {}
        query_params["q"] = params[:q] if params.key?(:q)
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
            path: "api/v1/public/brands/#{URI.encode_uri_component(params[:client_id].to_s)}/products",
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
            parsed_response = (response.body.to_s.empty? ? nil : Nexmail::Types::ProductList.load(response.body))
            [parsed_response, response]
          else
            error_class = Nexmail::Errors::ResponseError.subclass_for_code(code)
            raise error_class.new(response.body, code: code, headers: response.to_hash)
          end
        end
      end

      # Upserts on externalId. If this brand also has a connected storefront integration, that sync writes the same rows
      # and may overwrite these values on its next run.
      #
      # **Required scope:** `products:write`
      #
      # @param request_options [Hash]
      # @param params [Nexmail::Types::ProductInput]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :client_id
      #
      # @example
      #   client.products.upsert(
      #     client_id: "clientId",
      #     external_id: "sku-tee-blue",
      #     title: "Organic Cotton Tee"
      #   )
      #
      # @return [Nexmail::Types::ProductResponse]
      def upsert(request_options: {}, **params)
        params = Nexmail::Internal::Types::Utils.normalize_keys(params)
        path_param_names = %i[client_id]
        body_params = params.except(*path_param_names)

        request = Nexmail::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "api/v1/public/brands/#{URI.encode_uri_component(params[:client_id].to_s)}/products",
          body: Nexmail::Types::ProductInput.new(body_params).to_h,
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
          (response.body.to_s.empty? ? nil : Nexmail::Types::ProductResponse.load(response.body))
        else
          error_class = Nexmail::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # **Required scope:** `products:read`
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :client_id
      # @option params [String] :product_id
      #
      # @example
      #   client.products.get(
      #     client_id: "clientId",
      #     product_id: "productId"
      #   )
      #
      # @return [Nexmail::Types::ProductResponse]
      def get(request_options: {}, **params)
        params = Nexmail::Internal::Types::Utils.normalize_keys(params)
        request = Nexmail::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "api/v1/public/brands/#{URI.encode_uri_component(params[:client_id].to_s)}/products/#{URI.encode_uri_component(params[:product_id].to_s)}",
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nexmail::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : Nexmail::Types::ProductResponse.load(response.body))
        else
          error_class = Nexmail::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # Soft-deletes by archiving. A storefront sync that still lists the product will restore it on its next run.
      #
      # **Required scope:** `products:write`
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :client_id
      # @option params [String] :product_id
      #
      # @example
      #   client.products.delete(
      #     client_id: "clientId",
      #     product_id: "productId"
      #   )
      #
      # @return [Nexmail::Types::DeletedProductResponse]
      def delete(request_options: {}, **params)
        params = Nexmail::Internal::Types::Utils.normalize_keys(params)
        request = Nexmail::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "DELETE",
          path: "api/v1/public/brands/#{URI.encode_uri_component(params[:client_id].to_s)}/products/#{URI.encode_uri_component(params[:product_id].to_s)}",
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nexmail::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : Nexmail::Types::DeletedProductResponse.load(response.body))
        else
          error_class = Nexmail::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # Upserts many products in one call, matching on externalId. Items are independent: one bad item is reported in
      # results and does not roll back the others.
      #
      # **Required scope:** `products:write`
      # **Rate limit:** This endpoint is expensive to serve and is metered more tightly than ordinary reads and writes.
      # The budget is shared across every key in your organization. Read the `X-RateLimit-*` response headers for your
      # current allowance.
      #
      # @param request_options [Hash]
      # @param params [Nexmail::Products::Types::BulkProductUpsert]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :client_id
      #
      # @example
      #   client.products.bulk_upsert(
      #     client_id: "clientId",
      #     products: [{
      #       externalId: "sku-tee-blue",
      #       title: "Organic Cotton Tee"
      #     }]
      #   )
      #
      # @return [Nexmail::Types::BulkProductUpsertResponse]
      def bulk_upsert(request_options: {}, **params)
        params = Nexmail::Internal::Types::Utils.normalize_keys(params)
        request_data = Nexmail::Products::Types::BulkProductUpsert.new(params).to_h
        non_body_param_names = %w[clientId]
        body = request_data.except(*non_body_param_names)

        request = Nexmail::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "api/v1/public/brands/#{URI.encode_uri_component(params[:client_id].to_s)}/products/bulk",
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
          (response.body.to_s.empty? ? nil : Nexmail::Types::BulkProductUpsertResponse.load(response.body))
        else
          error_class = Nexmail::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end
    end
  end
end
