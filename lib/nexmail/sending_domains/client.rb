# frozen_string_literal: true

module Nexmail
  module SendingDomains
    class Client
      # @param client [Nexmail::Internal::Http::RawClient]
      #
      # @return [void]
      def initialize(client:)
        @client = client
      end

      # The domain, sender, verification status and sending state, with the DNS records to add and each record's status
      # as of the last check, and whether a DMARC record covers the domain (its own, inherited from the organizational
      # domain, or missing). sendingDomain is null until one is set up. 403 NATIVE_SENDING_DISABLED when the brand does
      # not send through nexmail; 404 not_found for a brand the key cannot reach.
      #
      # **Required scope:** `domains:read` or `domains:write`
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
      #   client.sending_domains.get_sending_domain(client_id: "clientId")
      #
      # @return [Nexmail::Types::SendingDomainResponse]
      def get_sending_domain(request_options: {}, **params)
        params = Nexmail::Internal::Types::Utils.normalize_keys(params)
        request = Nexmail::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "api/v1/public/brands/#{URI.encode_uri_component(params[:client_id].to_s)}/sending-domain",
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nexmail::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : Nexmail::Types::SendingDomainResponse.load(response.body))
        else
          error_class = Nexmail::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # Sets up the domain and sender and returns the DNS records to add: one DKIM TXT record, an MX and an SPF TXT
      # record at send.<domain>, and a recommended DMARC TXT record (skip it when the domain or its parent already has
      # one; two DMARC records break both). Idempotent: the same domain again keeps its DKIM key and verification and
      # updates the sender. A different domain replaces the current one and restarts verification. Verification then
      # runs on its own every five minutes for 72 hours; POST /sending-domain/verify checks now. Errors: 400
      # invalid_request (details.reason invalid_domain or invalid_sender), 409 conflict (details.reason
      # sending_domain_taken when another brand uses the domain, sends_in_progress when changing the domain while sends
      # are queued), 503 service_unavailable (details.reason sending_domain_provider_error). Changes need the
      # domains:write scope and a key minted by a member allowed to manage domains (403 forbidden otherwise). 403
      # NATIVE_SENDING_DISABLED when the brand does not send through nexmail; 404 not_found for a brand the key cannot
      # reach.
      #
      # **Required scope:** `domains:write`
      #
      # @param request_options [Hash]
      # @param params [Nexmail::SendingDomains::Types::SetupSendingDomain]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :client_id
      #
      # @example
      #   client.sending_domains.set_up_sending_domain(
      #     client_id: "clientId",
      #     domain: "domain",
      #     from_address: "fromAddress",
      #     from_name: "fromName"
      #   )
      #
      # @return [Nexmail::Types::SendingDomainResponse]
      def set_up_sending_domain(request_options: {}, **params)
        params = Nexmail::Internal::Types::Utils.normalize_keys(params)
        request_data = Nexmail::SendingDomains::Types::SetupSendingDomain.new(params).to_h
        non_body_param_names = %w[clientId]
        body = request_data.except(*non_body_param_names)

        request = Nexmail::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "PUT",
          path: "api/v1/public/brands/#{URI.encode_uri_component(params[:client_id].to_s)}/sending-domain",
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
          (response.body.to_s.empty? ? nil : Nexmail::Types::SendingDomainResponse.load(response.body))
        else
          error_class = Nexmail::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # Checks every record now and returns each one's status, plus the DMARC lookup. A failed domain starts over with a
      # fresh 72 hours. Checks within 20 seconds of the last one return that result. DMARC never holds verification
      # back. Errors: 404 not_found (details.reason sending_domain_not_found), 503 service_unavailable (details.reason
      # sending_domain_provider_error). Changes need the domains:write scope and a key minted by a member allowed to
      # manage domains (403 forbidden otherwise). 403 NATIVE_SENDING_DISABLED when the brand does not send through
      # nexmail; 404 not_found for a brand the key cannot reach.
      #
      # **Required scope:** `domains:write`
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
      #   client.sending_domains.verify_sending_domain(client_id: "clientId")
      #
      # @return [Nexmail::Types::SendingDomainResponse]
      def verify_sending_domain(request_options: {}, **params)
        params = Nexmail::Internal::Types::Utils.normalize_keys(params)
        request = Nexmail::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "api/v1/public/brands/#{URI.encode_uri_component(params[:client_id].to_s)}/sending-domain/verify",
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
          (response.body.to_s.empty? ? nil : Nexmail::Types::SendingDomainResponse.load(response.body))
        else
          error_class = Nexmail::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # Whether custom click tracking domains are offered (available), the CNAME target, the suggested host
      # (click.<sending domain>), the host links use right now, and the domain with its status, the record to add and
      # what is wrong when it is stuck. A pending domain is checked again when last checked over a minute ago. 403
      # NATIVE_SENDING_DISABLED when the brand does not send through nexmail; 404 not_found for a brand the key cannot
      # reach.
      #
      # **Required scope:** `domains:read` or `domains:write`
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
      #   client.sending_domains.get_click_tracking_domain(client_id: "clientId")
      #
      # @return [Nexmail::Types::ClickTrackingStateResponse]
      def get_click_tracking_domain(request_options: {}, **params)
        params = Nexmail::Internal::Types::Utils.normalize_keys(params)
        request = Nexmail::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "api/v1/public/brands/#{URI.encode_uri_component(params[:client_id].to_s)}/click-tracking-domain",
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nexmail::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : Nexmail::Types::ClickTrackingStateResponse.load(response.body))
        else
          error_class = Nexmail::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # Needs a verified sending domain. Uses click.<sending domain> unless another subdomain is given; idempotent for
      # the same host. Returns the one CNAME record to add. It must be DNS only (not proxied), and CAA records, if the
      # domain has any, must allow amazon.com. Links switch over only after DNS, the certificate and an HTTPS check
      # pass, within 72 hours. Errors: 400 invalid_request (details.reason invalid_hostname), 404 not_found
      # (details.reason sending_domain_not_found), 409 conflict (details.reason sending_domain_not_verified,
      # click_tracking_domain_exists or click_tracking_domain_taken), 503 service_unavailable (details.reason
      # click_tracking_unavailable where the feature is not offered). Changes need the domains:write scope and a key
      # minted by a member allowed to manage domains (403 forbidden otherwise). 403 NATIVE_SENDING_DISABLED when the
      # brand does not send through nexmail; 404 not_found for a brand the key cannot reach.
      #
      # **Required scope:** `domains:write`
      #
      # @param request_options [Hash]
      # @param params [Nexmail::SendingDomains::Types::SetupClickTrackingDomain]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :client_id
      #
      # @example
      #   client.sending_domains.set_up_click_tracking_domain(client_id: "clientId")
      #
      # @return [Nexmail::Types::ClickTrackingDomainResponse]
      def set_up_click_tracking_domain(request_options: {}, **params)
        params = Nexmail::Internal::Types::Utils.normalize_keys(params)
        request_data = Nexmail::SendingDomains::Types::SetupClickTrackingDomain.new(params).to_h
        non_body_param_names = %w[clientId]
        body = request_data.except(*non_body_param_names)

        request = Nexmail::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "PUT",
          path: "api/v1/public/brands/#{URI.encode_uri_component(params[:client_id].to_s)}/click-tracking-domain",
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
          (response.body.to_s.empty? ? nil : Nexmail::Types::ClickTrackingDomainResponse.load(response.body))
        else
          error_class = Nexmail::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # Links and opens in new mail go back to the default tracking domain first, then the domain is marked removed.
      # Links in mail already sent keep working. Returns the domain with status removed (or removing while the switch
      # back is retried). Errors: 404 not_found (details.reason click_tracking_domain_not_found), 503
      # service_unavailable (details.reason click_tracking_unavailable, or click_tracking_reset_failed when the switch
      # back failed; it is retried). Changes need the domains:write scope and a key minted by a member allowed to manage
      # domains (403 forbidden otherwise). 403 NATIVE_SENDING_DISABLED when the brand does not send through nexmail; 404
      # not_found for a brand the key cannot reach.
      #
      # **Required scope:** `domains:write`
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
      #   client.sending_domains.remove_click_tracking_domain(client_id: "clientId")
      #
      # @return [Nexmail::Types::ClickTrackingDomainResponse]
      def remove_click_tracking_domain(request_options: {}, **params)
        params = Nexmail::Internal::Types::Utils.normalize_keys(params)
        request = Nexmail::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "DELETE",
          path: "api/v1/public/brands/#{URI.encode_uri_component(params[:client_id].to_s)}/click-tracking-domain",
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nexmail::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : Nexmail::Types::ClickTrackingDomainResponse.load(response.body))
        else
          error_class = Nexmail::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # Moves a pending domain along without waiting for the five-minute check. A failed domain starts over with a fresh
      # 72 hours; an active one runs its HTTPS check. Errors: 404 not_found (details.reason
      # click_tracking_domain_not_found), 503 service_unavailable (details.reason click_tracking_unavailable). Changes
      # need the domains:write scope and a key minted by a member allowed to manage domains (403 forbidden otherwise).
      # 403 NATIVE_SENDING_DISABLED when the brand does not send through nexmail; 404 not_found for a brand the key
      # cannot reach.
      #
      # **Required scope:** `domains:write`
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
      #   client.sending_domains.recheck_click_tracking_domain(client_id: "clientId")
      #
      # @return [Nexmail::Types::ClickTrackingDomainResponse]
      def recheck_click_tracking_domain(request_options: {}, **params)
        params = Nexmail::Internal::Types::Utils.normalize_keys(params)
        request = Nexmail::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "api/v1/public/brands/#{URI.encode_uri_component(params[:client_id].to_s)}/click-tracking-domain/recheck",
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
          (response.body.to_s.empty? ? nil : Nexmail::Types::ClickTrackingDomainResponse.load(response.body))
        else
          error_class = Nexmail::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end
    end
  end
end
