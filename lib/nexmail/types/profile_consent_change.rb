# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class ProfileConsentChange < Internal::Types::Model
      field :source, -> { String }, optional: true, nullable: false

      field :ip_address, -> { String }, optional: true, nullable: false, api_name: "ipAddress"

      field :user_agent, -> { String }, optional: true, nullable: false, api_name: "userAgent"
    end
  end
end
