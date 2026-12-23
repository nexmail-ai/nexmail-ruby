# frozen_string_literal: true

module Nexmail
  module Profiles
    class Client
      # @param client [Nexmail::Internal::Http::RawClient]
      #
      # @return [void]
      def initialize(client:)
        @client = client
      end

      # Every profile of the brand with this exact address (case-insensitive), with custom properties, email consent,
      # suppression and list memberships. A brand can hold one person as several profiles (a store, an ESP and nexmail
      # each write their own row); they are returned oldest first, and the list is empty when there is none. Requires
      # the brand to send through nexmail: 403 NATIVE_SENDING_DISABLED when the organization does not, 404 when the
      # brand has no sending domain set up.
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
      # @option params [String] :email
      #
      # @example
      #   client.profiles.find_by_email(
      #     client_id: "clientId",
      #     email: "email"
      #   )
      #
      # @return [Nexmail::Types::ProfilesResponse]
      def find_by_email(request_options: {}, **params)
        params = Nexmail::Internal::Types::Utils.normalize_keys(params)
        query_params = {}
        query_params["email"] = params[:email] if params.key?(:email)

        request = Nexmail::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "api/v1/public/brands/#{URI.encode_uri_component(params[:client_id].to_s)}/profiles",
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
          (response.body.to_s.empty? ? nil : Nexmail::Types::ProfilesResponse.load(response.body))
        else
          error_class = Nexmail::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # Upserts on externalId when given, else on email (case-insensitive), within the brand. Names are set when given;
      # properties merge into the existing ones. Requires the brand to send through nexmail: 403 NATIVE_SENDING_DISABLED
      # when the organization does not, 404 when the brand has no sending domain set up.
      #
      # **Required scope:** `profiles:write`
      #
      # @param request_options [Hash]
      # @param params [Nexmail::Profiles::Types::ProfileInput]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :client_id
      #
      # @example
      #   client.profiles.upsert(
      #     client_id: "clientId",
      #     email: "email"
      #   )
      #
      # @return [Nexmail::Types::ProfileResponse]
      def upsert(request_options: {}, **params)
        params = Nexmail::Internal::Types::Utils.normalize_keys(params)
        request_data = Nexmail::Profiles::Types::ProfileInput.new(params).to_h
        non_body_param_names = %w[clientId]
        body = request_data.except(*non_body_param_names)

        request = Nexmail::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "api/v1/public/brands/#{URI.encode_uri_component(params[:client_id].to_s)}/profiles",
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
          (response.body.to_s.empty? ? nil : Nexmail::Types::ProfileResponse.load(response.body))
        else
          error_class = Nexmail::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # One profile by its nexmail id: identifiers, names, custom properties, email consent, the suppression that blocks
      # its address (if any) and its memberships of the brand's lists. 404 when the profile is not the brand's.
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
      # @option params [String] :profile_id
      #
      # @example
      #   client.profiles.get(
      #     client_id: "clientId",
      #     profile_id: "profileId"
      #   )
      #
      # @return [Nexmail::Types::ProfileDetailResponse]
      def get(request_options: {}, **params)
        params = Nexmail::Internal::Types::Utils.normalize_keys(params)
        request = Nexmail::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "api/v1/public/brands/#{URI.encode_uri_component(params[:client_id].to_s)}/profiles/#{URI.encode_uri_component(params[:profile_id].to_s)}",
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nexmail::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : Nexmail::Types::ProfileDetailResponse.load(response.body))
        else
          error_class = Nexmail::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # Erases the person this profile belongs to from the brand: the profile and every other profile of the brand with
      # the same address, their identities, list memberships, consent records, flow runs and send history links, at
      # once. Their events are deleted asynchronously, about 15 to 20 minutes later (ClickHouse rows are hidden from
      # every read when that step runs and physically removed at the next merge of their parts); poll GET
      # /privacy-requests/{requestId}. The address is kept only as a one-way hash, as an unsubscribe, so nexmail never
      # mails the person again (from an import, a sync or an old send); a new signup by the person is new consent and
      # lifts it. Daily metric counts keep the person's contribution, with no identifier. Other brands' data is never
      # touched. Irreversible. This erases what nexmail holds: a full erasure also needs the person deleted in the
      # brand's store (Shopify) and in Klaviyo, or their next sync brings the profile back; the tombstone still stops
      # mail if it does. 404 when the profile is not the brand's.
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
      # @option params [String] :profile_id
      #
      # @example
      #   client.profiles.delete(
      #     client_id: "clientId",
      #     profile_id: "profileId"
      #   )
      #
      # @return [Nexmail::Types::PrivacyRequestResponse]
      def delete(request_options: {}, **params)
        params = Nexmail::Internal::Types::Utils.normalize_keys(params)
        request = Nexmail::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "DELETE",
          path: "api/v1/public/brands/#{URI.encode_uri_component(params[:client_id].to_s)}/profiles/#{URI.encode_uri_component(params[:profile_id].to_s)}",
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

      # Brand-wide email unsubscribe, as the unsubscribe link in an email does: the profile leaves every list of the
      # brand (pending signups included), its email consent becomes unsubscribed, its address is suppressed for the
      # brand, and a consent record is written for each change. Only a new subscribe (a signup, or POST
      # /lists/{listId}/subscribe) brings it back. already_unsubscribed means nothing changed. 404 when the profile is
      # not the brand's.
      #
      # **Required scope:** `lists:write`
      #
      # @param request_options [Hash]
      # @param params [Nexmail::Types::ProfileConsentChange]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :client_id
      # @option params [String] :profile_id
      #
      # @example
      #   client.profiles.unsubscribe(
      #     client_id: "clientId",
      #     profile_id: "profileId"
      #   )
      #
      # @return [Nexmail::Types::ProfileUnsubscribeResponse]
      def unsubscribe(request_options: {}, **params)
        params = Nexmail::Internal::Types::Utils.normalize_keys(params)
        path_param_names = %i[client_id profile_id]
        body_params = params.except(*path_param_names)

        request = Nexmail::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "api/v1/public/brands/#{URI.encode_uri_component(params[:client_id].to_s)}/profiles/#{URI.encode_uri_component(params[:profile_id].to_s)}/unsubscribe",
          body: Nexmail::Types::ProfileConsentChange.new(body_params).to_h,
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
          (response.body.to_s.empty? ? nil : Nexmail::Types::ProfileUnsubscribeResponse.load(response.body))
        else
          error_class = Nexmail::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # Manual suppression: the address is never mailed by the brand again, whatever its list memberships, and a signup
      # does not lift it (only the brand can, in the dashboard). Upgrades an earlier unsubscribe; a complaint, an
      # imported or a manual suppression is left as it is and reported as already_suppressed. Writes a consent record
      # when it changes something. 404 when the profile is not the brand's, 422 when it has no email address.
      #
      # **Required scope:** `lists:write`
      #
      # @param request_options [Hash]
      # @param params [Nexmail::Types::ProfileConsentChange]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :client_id
      # @option params [String] :profile_id
      #
      # @example
      #   client.profiles.suppress(
      #     client_id: "clientId",
      #     profile_id: "profileId"
      #   )
      #
      # @return [Nexmail::Types::ProfileSuppressResponse]
      def suppress(request_options: {}, **params)
        params = Nexmail::Internal::Types::Utils.normalize_keys(params)
        path_param_names = %i[client_id profile_id]
        body_params = params.except(*path_param_names)

        request = Nexmail::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "api/v1/public/brands/#{URI.encode_uri_component(params[:client_id].to_s)}/profiles/#{URI.encode_uri_component(params[:profile_id].to_s)}/suppress",
          body: Nexmail::Types::ProfileConsentChange.new(body_params).to_h,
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
          (response.body.to_s.empty? ? nil : Nexmail::Types::ProfileSuppressResponse.load(response.body))
        else
          error_class = Nexmail::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # Sets (null removes) custom properties on one profile by its nexmail id (the profileId a create or update
      # returned). Values are checked against the brand's property catalog types, leniently; unknown keys are accepted
      # and added to the catalog. Reserved keys (email, phone, phone_number, first_name, last_name, $-prefixed) are
      # ignored and listed in ignoredKeys. 404 when the profile is not the brand's. 422 when a value does not fit its
      # property's type, a key holds ] or |, or the profile would pass 200 keys or 32 KB.
      #
      # **Required scope:** `profiles:write`
      #
      # @param request_options [Hash]
      # @param params [Nexmail::Profiles::Types::ProfilePropertiesInput]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :client_id
      # @option params [String] :profile_id
      #
      # @example
      #   client.profiles.update_properties(
      #     client_id: "clientId",
      #     profile_id: "profileId",
      #     properties: {
      #       key: "value"
      #     }
      #   )
      #
      # @return [Nexmail::Types::ProfilePropertiesResponse]
      def update_properties(request_options: {}, **params)
        params = Nexmail::Internal::Types::Utils.normalize_keys(params)
        request_data = Nexmail::Profiles::Types::ProfilePropertiesInput.new(params).to_h
        non_body_param_names = %w[clientId profileId]
        body = request_data.except(*non_body_param_names)

        request = Nexmail::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "PATCH",
          path: "api/v1/public/brands/#{URI.encode_uri_component(params[:client_id].to_s)}/profiles/#{URI.encode_uri_component(params[:profile_id].to_s)}/properties",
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
          (response.body.to_s.empty? ? nil : Nexmail::Types::ProfilePropertiesResponse.load(response.body))
        else
          error_class = Nexmail::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end
    end
  end
end
