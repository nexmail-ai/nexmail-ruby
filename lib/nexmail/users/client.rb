# frozen_string_literal: true

module Nexmail
  module Users
    class Client
      # @param client [Nexmail::Internal::Http::RawClient]
      #
      # @return [void]
      def initialize(client:)
        @client = client
      end

      # For bringing your users over. Each is saved as in PUT /users/{userId}, and one that cannot be does not stop the
      # others: it has an error in the answer.
      #
      # **Required scope:** `profiles:write`
      #
      # @param request_options [Hash]
      # @param params [Nexmail::Users::Types::UsersBatchInput]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :client_id
      #
      # @example
      #   client.users.save_batch(
      #     client_id: "clientId",
      #     users: [{
      #       userId: "userId"
      #     }]
      #   )
      #
      # @return [Nexmail::Types::UsersBatchResponse]
      def save_batch(request_options: {}, **params)
        params = Nexmail::Internal::Types::Utils.normalize_keys(params)
        request_data = Nexmail::Users::Types::UsersBatchInput.new(params).to_h
        non_body_param_names = %w[clientId]
        body = request_data.except(*non_body_param_names)

        request = Nexmail::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "api/v1/public/brands/#{URI.encode_uri_component(params[:client_id].to_s)}/users/batch",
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
          (response.body.to_s.empty? ? nil : Nexmail::Types::UsersBatchResponse.load(response.body))
        else
          error_class = Nexmail::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # The person with this user ID: their address and the phones they are signed in on, with whether a push would show
      # on each. GET /profiles/{profileId} has the rest.
      #
      # **Required scope:** `profiles:read`
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :client_id
      # @option params [String] :user_id
      #
      # @example
      #   client.users.get(
      #     client_id: "clientId",
      #     user_id: "userId"
      #   )
      #
      # @return [Nexmail::Types::UserResponse]
      def get(request_options: {}, **params)
        params = Nexmail::Internal::Types::Utils.normalize_keys(params)
        request = Nexmail::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "api/v1/public/brands/#{URI.encode_uri_component(params[:client_id].to_s)}/users/#{URI.encode_uri_component(params[:user_id].to_s)}",
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nexmail::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : Nexmail::Types::UserResponse.load(response.body))
        else
          error_class = Nexmail::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # Stores what your server knows about the person with this user ID; a field you leave out is left as it is, and
      # properties merge into the existing ones. A new user ID with an email joins the person who has that address,
      # unless that person already has another user ID. Optional: signing in from your app, and sending with a userId
      # and an email, create the user too. It never changes email consent.
      #
      # **Required scope:** `profiles:write`
      #
      # @param request_options [Hash]
      # @param params [Nexmail::Users::Types::UserInput]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :client_id
      # @option params [String] :user_id
      #
      # @example
      #   client.users.save(
      #     client_id: "clientId",
      #     user_id: "userId"
      #   )
      #
      # @return [Nexmail::Types::SavedUserResponse]
      def save(request_options: {}, **params)
        params = Nexmail::Internal::Types::Utils.normalize_keys(params)
        request_data = Nexmail::Users::Types::UserInput.new(params).to_h
        non_body_param_names = %w[clientId userId]
        body = request_data.except(*non_body_param_names)

        request = Nexmail::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "PUT",
          path: "api/v1/public/brands/#{URI.encode_uri_component(params[:client_id].to_s)}/users/#{URI.encode_uri_component(params[:user_id].to_s)}",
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
          (response.body.to_s.empty? ? nil : Nexmail::Types::SavedUserResponse.load(response.body))
        else
          error_class = Nexmail::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # Erases the person, for when they delete their account: as DELETE /profiles/{profileId}, and it cannot be undone.
      # Their phones stop getting pushes, messages still waiting are not sent, and the content of sent ones is deleted.
      # Everyone in the brand with the same email address counts as the same person. Follow it with GET
      # /privacy-requests/{requestId}.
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
      # @option params [String] :user_id
      #
      # @example
      #   client.users.delete(
      #     client_id: "clientId",
      #     user_id: "userId"
      #   )
      #
      # @return [Nexmail::Types::PrivacyRequestResponse]
      def delete(request_options: {}, **params)
        params = Nexmail::Internal::Types::Utils.normalize_keys(params)
        request = Nexmail::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "DELETE",
          path: "api/v1/public/brands/#{URI.encode_uri_component(params[:client_id].to_s)}/users/#{URI.encode_uri_component(params[:user_id].to_s)}",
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
