# frozen_string_literal: true

module Nexmail
  module PrivacyRequests
    class Client
      # @param client [Nexmail::Internal::Http::RawClient]
      #
      # @return [void]
      def initialize(client:)
        @client = client
      end

      # processing until the person's events are deleted (about 15 to 20 minutes after the request), then completed. 404
      # for a request of another brand.
      #
      # **Required scope:** `profiles:delete`
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :client_id
      # @option params [String] :request_id
      #
      # @example
      #   client.privacy_requests.get(
      #     client_id: "clientId",
      #     request_id: "requestId"
      #   )
      #
      # @return [Nexmail::Types::PrivacyRequestResponse]
      def get(request_options: {}, **params)
        params = Nexmail::Internal::Types::Utils.normalize_keys(params)
        request = Nexmail::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "api/v1/public/brands/#{URI.encode_uri_component(params[:client_id].to_s)}/privacy-requests/#{URI.encode_uri_component(params[:request_id].to_s)}",
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nexmail::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : Nexmail::Types::PrivacyRequestResponse.load(response.body))
        else
          error_class = Nexmail::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end
    end
  end
end
