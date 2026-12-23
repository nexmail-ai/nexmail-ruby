# frozen_string_literal: true

module Nexmail
  module Messages
    class Client
      # @param client [Nexmail::Internal::Http::RawClient]
      #
      # @return [void]
      def initialize(client:)
        @client = client
      end

      # Sends a push, an email, or both, to one person or to a list: a receipt, a login code, a new comment. Name people
      # by email, by your own userId, or by both. It is accepted at once and sent within seconds; each person on each
      # channel is a message of its own, to follow with GET /messages/{messageId}, GET /sends/{sendId} or the message.*
      # webhooks. Someone who cannot be reached fails alone: their message comes back failed, with the reason, and the
      # others go out. An address that bounced or complained is not sent to. A marketing unsubscribe does not stop these
      # messages, so do not send marketing here. Send an Idempotency-Key to make retries safe.
      #
      # **Required scope:** `messages:send`
      #
      # @param request_options [Hash]
      # @param params [Nexmail::Types::SendMessage]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :client_id
      # @option params [String, nil] :idempotency_key
      #
      # @example
      #   client.messages.send_(
      #     client_id: "clientId",
      #     to: {}
      #   )
      #
      # @return [Nexmail::Types::AcceptedSendResponse]
      def send_(request_options: {}, **params)
        params = Nexmail::Internal::Types::Utils.normalize_keys(params)
        path_param_names = %i[client_id idempotency_key]
        body_params = params.except(*path_param_names)

        headers = {}
        headers["Idempotency-Key"] = params[:idempotency_key] unless params[:idempotency_key].nil?

        request = Nexmail::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "api/v1/public/brands/#{URI.encode_uri_component(params[:client_id].to_s)}/messages",
          headers: headers,
          body: Nexmail::Types::SendMessage.new(body_params).to_h,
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
          (response.body.to_s.empty? ? nil : Nexmail::Types::AcceptedSendResponse.load(response.body))
        else
          error_class = Nexmail::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # For content that differs per person: up to 100 sends, each as in POST /messages, and up to 1,000 people in all.
      # The answer has one result per send, in your order. A malformed one refuses the whole request, and nothing is
      # sent.
      #
      # **Required scope:** `messages:send`
      #
      # @param request_options [Hash]
      # @param params [Nexmail::Messages::Types::SendMessageBatch]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :client_id
      # @option params [String, nil] :idempotency_key
      #
      # @example
      #   client.messages.send_batch(
      #     client_id: "clientId",
      #     sends: [{
      #       to: {}
      #     }]
      #   )
      #
      # @return [Nexmail::Types::AcceptedSendsResponse]
      def send_batch(request_options: {}, **params)
        params = Nexmail::Internal::Types::Utils.normalize_keys(params)
        request_data = Nexmail::Messages::Types::SendMessageBatch.new(params).to_h
        non_body_param_names = %w[clientId Idempotency-Key]
        body = request_data.except(*non_body_param_names)

        headers = {}
        headers["Idempotency-Key"] = params[:idempotency_key] unless params[:idempotency_key].nil?

        request = Nexmail::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "api/v1/public/brands/#{URI.encode_uri_component(params[:client_id].to_s)}/messages/batch",
          headers: headers,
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
          (response.body.to_s.empty? ? nil : Nexmail::Types::AcceptedSendsResponse.load(response.body))
        else
          error_class = Nexmail::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # Takes the body of POST /messages and answers how many people each channel would reach, and why it would not
      # reach the rest. Nothing is sent or stored.
      #
      # **Required scope:** `messages:send`
      #
      # @param request_options [Hash]
      # @param params [Nexmail::Types::SendMessage]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :client_id
      #
      # @example
      #   client.messages.estimate(
      #     client_id: "clientId",
      #     to: {}
      #   )
      #
      # @return [Nexmail::Types::SendEstimateResponse]
      def estimate(request_options: {}, **params)
        params = Nexmail::Internal::Types::Utils.normalize_keys(params)
        path_param_names = %i[client_id idempotency_key]
        body_params = params.except(*path_param_names)

        request = Nexmail::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "api/v1/public/brands/#{URI.encode_uri_component(params[:client_id].to_s)}/messages/estimate",
          body: Nexmail::Types::SendMessage.new(body_params).to_h,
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
          (response.body.to_s.empty? ? nil : Nexmail::Types::SendEstimateResponse.load(response.body))
        else
          error_class = Nexmail::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # How far one message to one person got. Messages are kept for 30 days.
      #
      # **Required scope:** `messages:send`
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :client_id
      # @option params [String] :message_id
      #
      # @example
      #   client.messages.get(
      #     client_id: "clientId",
      #     message_id: "messageId"
      #   )
      #
      # @return [Nexmail::Types::MessageResponse]
      def get(request_options: {}, **params)
        params = Nexmail::Internal::Types::Utils.normalize_keys(params)
        request = Nexmail::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "api/v1/public/brands/#{URI.encode_uri_component(params[:client_id].to_s)}/messages/#{URI.encode_uri_component(params[:message_id].to_s)}",
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nexmail::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : Nexmail::Types::MessageResponse.load(response.body))
        else
          error_class = Nexmail::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # How many of one request's messages were sent, opened, failed and so on, per channel, and why they failed. Kept
      # for 30 days.
      #
      # **Required scope:** `messages:send`
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :client_id
      # @option params [String] :send_id
      #
      # @example
      #   client.messages.get_send(
      #     client_id: "clientId",
      #     send_id: "sendId"
      #   )
      #
      # @return [Nexmail::Types::SendTotalsResponse]
      def get_send(request_options: {}, **params)
        params = Nexmail::Internal::Types::Utils.normalize_keys(params)
        request = Nexmail::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "api/v1/public/brands/#{URI.encode_uri_component(params[:client_id].to_s)}/sends/#{URI.encode_uri_component(params[:send_id].to_s)}",
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nexmail::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : Nexmail::Types::SendTotalsResponse.load(response.body))
        else
          error_class = Nexmail::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end
    end
  end
end
