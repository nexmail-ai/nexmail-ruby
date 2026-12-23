# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class SendingDNSRecord < Internal::Types::Model
      field :type, -> { Nexmail::Types::SendingDNSRecordType }, optional: false, nullable: false

      field :name, -> { String }, optional: false, nullable: false

      field :relative_name, -> { String }, optional: false, nullable: false, api_name: "relativeName"

      field :value, -> { String }, optional: false, nullable: false

      field :priority, -> { Float }, optional: true, nullable: false

      field :purpose, -> { Nexmail::Types::SendingDNSRecordPurpose }, optional: false, nullable: false

      field :required, -> { Internal::Types::Boolean }, optional: false, nullable: false

      field :status, -> { Nexmail::Types::SendingDNSRecordStatus }, optional: false, nullable: false

      field :note, -> { String }, optional: false, nullable: true
    end
  end
end
