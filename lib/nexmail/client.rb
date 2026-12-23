# frozen_string_literal: true

module Nexmail
  class Client
    # @param base_url [String, nil]
    # @param token [String]
    # @param max_retries [Integer]
    # @param timeout [Numeric]
    #
    # @return [void]
    def initialize(base_url: nil, token: ENV.fetch("NEXMAIL_API_KEY", nil), max_retries: 2, timeout: 60)
      @raw_client = Nexmail::Internal::Http::RawClient.new(
        base_url: base_url || Nexmail::Environment::DEFAULT,
        headers: {
          "X-Fern-Language" => "Ruby",
          Authorization: "Bearer #{token}"
        },
        max_retries: max_retries,
        timeout: timeout
      )
    end

    # @return [Nexmail::Brands::Client]
    def brands
      @brands ||= Nexmail::Brands::Client.new(client: @raw_client)
    end

    # @return [Nexmail::Knowledge::Client]
    def knowledge
      @knowledge ||= Nexmail::Knowledge::Client.new(client: @raw_client)
    end

    # @return [Nexmail::Products::Client]
    def products
      @products ||= Nexmail::Products::Client.new(client: @raw_client)
    end

    # @return [Nexmail::Templates::Client]
    def templates
      @templates ||= Nexmail::Templates::Client.new(client: @raw_client)
    end

    # @return [Nexmail::Tickets::Client]
    def tickets
      @tickets ||= Nexmail::Tickets::Client.new(client: @raw_client)
    end

    # @return [Nexmail::Media::Client]
    def media
      @media ||= Nexmail::Media::Client.new(client: @raw_client)
    end

    # @return [Nexmail::Esp::Client]
    def esp
      @esp ||= Nexmail::Esp::Client.new(client: @raw_client)
    end

    # @return [Nexmail::Webhooks::Client]
    def webhooks
      @webhooks ||= Nexmail::Webhooks::Client.new(client: @raw_client)
    end

    # @return [Nexmail::Users::Client]
    def users
      @users ||= Nexmail::Users::Client.new(client: @raw_client)
    end

    # @return [Nexmail::Profiles::Client]
    def profiles
      @profiles ||= Nexmail::Profiles::Client.new(client: @raw_client)
    end

    # @return [Nexmail::PrivacyRequests::Client]
    def privacy_requests
      @privacy_requests ||= Nexmail::PrivacyRequests::Client.new(client: @raw_client)
    end

    # @return [Nexmail::Lists::Client]
    def lists
      @lists ||= Nexmail::Lists::Client.new(client: @raw_client)
    end

    # @return [Nexmail::Events::Client]
    def events
      @events ||= Nexmail::Events::Client.new(client: @raw_client)
    end

    # @return [Nexmail::SendingDomains::Client]
    def sending_domains
      @sending_domains ||= Nexmail::SendingDomains::Client.new(client: @raw_client)
    end

    # @return [Nexmail::Messages::Client]
    def messages
      @messages ||= Nexmail::Messages::Client.new(client: @raw_client)
    end
  end
end
