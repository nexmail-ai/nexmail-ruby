# frozen_string_literal: true

module Nexmail
  module Esp
    class Client
      # @param client [Nexmail::Internal::Http::RawClient]
      #
      # @return [void]
      def initialize(client:)
        @client = client
      end

      # **Required scope:** `esp:read`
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
      #   client.esp.integrations(client_id: "clientId")
      #
      # @return [Nexmail::Types::EspIntegrationsResponse]
      def integrations(request_options: {}, **params)
        params = Nexmail::Internal::Types::Utils.normalize_keys(params)
        request = Nexmail::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "api/v1/public/brands/#{URI.encode_uri_component(params[:client_id].to_s)}/esp/integrations",
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nexmail::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : Nexmail::Types::EspIntegrationsResponse.load(response.body))
        else
          error_class = Nexmail::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # **Required scope:** `esp:read`
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :client_id
      # @option params [String, nil] :esp_provider
      # @option params [String, nil] :search
      # @option params [Integer, nil] :limit
      #
      # @example
      #   client.esp.audiences(client_id: "clientId")
      #
      # @return [Nexmail::Types::EspAudiencesResponse]
      def audiences(request_options: {}, **params)
        params = Nexmail::Internal::Types::Utils.normalize_keys(params)
        query_params = {}
        query_params["espProvider"] = params[:esp_provider] if params.key?(:esp_provider)
        query_params["search"] = params[:search] if params.key?(:search)
        query_params["limit"] = params[:limit] if params.key?(:limit)

        request = Nexmail::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "api/v1/public/brands/#{URI.encode_uri_component(params[:client_id].to_s)}/esp/audiences",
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
          (response.body.to_s.empty? ? nil : Nexmail::Types::EspAudiencesResponse.load(response.body))
        else
          error_class = Nexmail::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # Use this to decide whether to update an existing ESP template or create a new one.
      #
      # **Required scope:** `esp:read`
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :client_id
      # @option params [String, nil] :template_id
      #
      # @example
      #   client.esp.exports(
      #     client_id: "clientId",
      #     template_id: ["templateId"]
      #   )
      #
      # @return [Nexmail::Types::EspExportList]
      def exports(request_options: {}, **params)
        params = Nexmail::Internal::Types::Utils.normalize_keys(params)
        query_params = {}
        query_params["templateId"] = params[:template_id] if params.key?(:template_id)

        request = Nexmail::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "api/v1/public/brands/#{URI.encode_uri_component(params[:client_id].to_s)}/esp/exports",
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
          (response.body.to_s.empty? ? nil : Nexmail::Types::EspExportList.load(response.body))
        else
          error_class = Nexmail::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # Compiles the template server-side at request time, so the export always reflects the current version.
      #
      # **Required scope:** `esp:export`
      # **Rate limit:** This endpoint is expensive to serve and is metered more tightly than ordinary reads and writes.
      # The budget is shared across every key in your organization. Read the `X-RateLimit-*` response headers for your
      # current allowance.
      #
      # @param request_options [Hash]
      # @param params [Nexmail::Esp::Types::EspExportTemplate]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :client_id
      #
      # @example
      #   client.esp.export_template(
      #     client_id: "clientId",
      #     template_id: "templateId"
      #   )
      #
      # @return [Nexmail::Types::EspExportResponse]
      def export_template(request_options: {}, **params)
        params = Nexmail::Internal::Types::Utils.normalize_keys(params)
        request_data = Nexmail::Esp::Types::EspExportTemplate.new(params).to_h
        non_body_param_names = %w[clientId]
        body = request_data.except(*non_body_param_names)

        request = Nexmail::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "api/v1/public/brands/#{URI.encode_uri_component(params[:client_id].to_s)}/esp/export-template",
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
          (response.body.to_s.empty? ? nil : Nexmail::Types::EspExportResponse.load(response.body))
        else
          error_class = Nexmail::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # Syncs the template into the ESP first, so calling export-template beforehand is unnecessary. Creates a draft
      # unless publishAfterCreate is true, which additionally requires the esp:send scope.
      #
      # **Required scope:** `esp:export`
      # **Rate limit:** This endpoint is expensive to serve and is metered more tightly than ordinary reads and writes.
      # The budget is shared across every key in your organization. Read the `X-RateLimit-*` response headers for your
      # current allowance.
      #
      # @param request_options [Hash]
      # @param params [Nexmail::Esp::Types::EspCreateCampaign]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :client_id
      #
      # @example
      #   client.esp.create_campaign(
      #     client_id: "clientId",
      #     template_id: "templateId",
      #     subject: "subject",
      #     from_name: "fromName",
      #     from_email: "fromEmail",
      #     include_audience_ids: ["includeAudienceIds"],
      #     send_time_option: "scheduled"
      #   )
      #
      # @return [Nexmail::Types::EspCampaignResponse]
      def create_campaign(request_options: {}, **params)
        params = Nexmail::Internal::Types::Utils.normalize_keys(params)
        request_data = Nexmail::Esp::Types::EspCreateCampaign.new(params).to_h
        non_body_param_names = %w[clientId]
        body = request_data.except(*non_body_param_names)

        request = Nexmail::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "api/v1/public/brands/#{URI.encode_uri_component(params[:client_id].to_s)}/esp/campaigns",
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
          (response.body.to_s.empty? ? nil : Nexmail::Types::EspCampaignResponse.load(response.body))
        else
          error_class = Nexmail::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # The brand's default sender first, then its saved senders, most recently used first. Pass one's fromName and
      # fromEmail when creating a campaign; a new sender is saved to the brand when used.
      #
      # **Required scope:** `esp:read`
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
      #   client.esp.senders(client_id: "clientId")
      #
      # @return [Nexmail::Types::EspSendersResponse]
      def senders(request_options: {}, **params)
        params = Nexmail::Internal::Types::Utils.normalize_keys(params)
        request = Nexmail::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "api/v1/public/brands/#{URI.encode_uri_component(params[:client_id].to_s)}/esp/senders",
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nexmail::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : Nexmail::Types::EspSendersResponse.load(response.body))
        else
          error_class = Nexmail::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # nexmail-made omnichannel campaigns that are still drafts, newest first, with their email paths.
      #
      # **Required scope:** `esp:read`
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :client_id
      # @option params [String, nil] :esp_provider
      #
      # @example
      #   client.esp.omnichannel_drafts(client_id: "clientId")
      #
      # @return [Nexmail::Types::EspOmnichannelDraftsResponse]
      def omnichannel_drafts(request_options: {}, **params)
        params = Nexmail::Internal::Types::Utils.normalize_keys(params)
        query_params = {}
        query_params["espProvider"] = params[:esp_provider] if params.key?(:esp_provider)

        request = Nexmail::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "api/v1/public/brands/#{URI.encode_uri_component(params[:client_id].to_s)}/esp/omnichannel-drafts",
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
          (response.body.to_s.empty? ? nil : Nexmail::Types::EspOmnichannelDraftsResponse.load(response.body))
        else
          error_class = Nexmail::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # Adds one email with its own audience to a nexmail-made omnichannel campaign that is still a draft. Never
      # schedules or sends; 409 OMNICHANNEL_NOT_DRAFT once the campaign has left draft.
      #
      # **Required scope:** `esp:export`
      # **Rate limit:** This endpoint is expensive to serve and is metered more tightly than ordinary reads and writes.
      # The budget is shared across every key in your organization. Read the `X-RateLimit-*` response headers for your
      # current allowance.
      #
      # @param request_options [Hash]
      # @param params [Nexmail::Esp::Types::EspAddOmnichannelPath]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :client_id
      # @option params [String] :esp_campaign_id
      #
      # @example
      #   client.esp.add_omnichannel_path(
      #     client_id: "clientId",
      #     esp_campaign_id: "espCampaignId",
      #     template_id: "templateId",
      #     include_audience_ids: ["includeAudienceIds"]
      #   )
      #
      # @return [Nexmail::Types::EspAddOmnichannelPathResponse]
      def add_omnichannel_path(request_options: {}, **params)
        params = Nexmail::Internal::Types::Utils.normalize_keys(params)
        request_data = Nexmail::Esp::Types::EspAddOmnichannelPath.new(params).to_h
        non_body_param_names = %w[clientId espCampaignId]
        body = request_data.except(*non_body_param_names)

        request = Nexmail::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "api/v1/public/brands/#{URI.encode_uri_component(params[:client_id].to_s)}/esp/omnichannel-drafts/#{URI.encode_uri_component(params[:esp_campaign_id].to_s)}/paths",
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
          (response.body.to_s.empty? ? nil : Nexmail::Types::EspAddOmnichannelPathResponse.load(response.body))
        else
          error_class = Nexmail::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end
    end
  end
end
