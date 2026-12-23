# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class SendingDomain < Internal::Types::Model
      field :domain, -> { String }, optional: false, nullable: false

      field :from_address, -> { String }, optional: false, nullable: false, api_name: "fromAddress"

      field :from_name, -> { String }, optional: false, nullable: false, api_name: "fromName"

      field :reply_to, -> { String }, optional: false, nullable: true, api_name: "replyTo"

      field :mail_from_domain, -> { String }, optional: false, nullable: true, api_name: "mailFromDomain"

      field :status, -> { Nexmail::Types::SendingDomainStatus }, optional: false, nullable: false

      field :sending_state, -> { Nexmail::Types::SendingDomainSendingState }, optional: false, nullable: false, api_name: "sendingState"

      field :paused_reason, -> { String }, optional: false, nullable: true, api_name: "pausedReason"

      field :records, -> { Internal::Types::Array[Nexmail::Types::SendingDNSRecord] }, optional: false, nullable: false

      field :dmarc, -> { Nexmail::Types::SendingDmarc }, optional: false, nullable: false

      field :last_checked_at, -> { String }, optional: false, nullable: true, api_name: "lastCheckedAt"

      field :last_error, -> { String }, optional: false, nullable: true, api_name: "lastError"
    end
  end
end
