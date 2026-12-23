# frozen_string_literal: true

module Nexmail
  module Events
    class Client
      # @param client [Nexmail::Internal::Http::RawClient]
      #
      # @return [void]
      def initialize(client:)
        @client = client
      end

      # Creates or updates the profile like POST /profiles (userId, email or externalId required), stores the event, and
      # starts every live flow triggered by this metric for that profile if it consents to email marketing. Send a
      # uniqueId to make retries safe: the same uniqueId is stored once and starts flows once. Refused with 422: a
      # metric name nexmail writes itself (email engagement, bounces, subscribes, unsubscribes), or a new name once the
      # brand already sends 200 distinct names. 'Placed Order' and the other commerce metrics are read as orders,
      # product views, carts and checkouts by analytics. Requires the brand to send email or push through nexmail: 403
      # NATIVE_SENDING_DISABLED when it does neither, 404 when it sends email and has no sending domain set up.
      #
      # **Required scope:** `events:write`
      #
      # @param request_options [Hash]
      # @param params [Nexmail::Events::Types::Event]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :client_id
      #
      # @example
      #   client.events.create(
      #     client_id: "clientId",
      #     metric: "metric",
      #     profile: {}
      #   )
      #
      # @return [Nexmail::Types::EventResponse]
      def create(request_options: {}, **params)
        params = Nexmail::Internal::Types::Utils.normalize_keys(params)
        request_data = Nexmail::Events::Types::Event.new(params).to_h
        non_body_param_names = %w[clientId]
        body = request_data.except(*non_body_param_names)

        request = Nexmail::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "api/v1/public/brands/#{URI.encode_uri_component(params[:client_id].to_s)}/events",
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
          (response.body.to_s.empty? ? nil : Nexmail::Types::EventResponse.load(response.body))
        else
          error_class = Nexmail::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end
    end
  end
end
