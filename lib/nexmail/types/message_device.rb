# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class MessageDevice < Internal::Types::Model
      field :platform, -> { Nexmail::Types::MessageDevicePlatform }, optional: false, nullable: false

      field :status, -> { Nexmail::Types::MessageDeviceStatus }, optional: false, nullable: false

      field :error_code, -> { String }, optional: false, nullable: true, api_name: "errorCode"
    end
  end
end
