# frozen_string_literal: true

module Nexmail
  module SendingDomains
    module Types
      class SetupSendingDomain < Internal::Types::Model
        field :client_id, -> { String }, optional: false, nullable: false, api_name: "clientId"

        field :domain, -> { String }, optional: false, nullable: false

        field :from_address, -> { String }, optional: false, nullable: false, api_name: "fromAddress"

        field :from_name, -> { String }, optional: false, nullable: false, api_name: "fromName"

        field :reply_to, -> { String }, optional: true, nullable: true, api_name: "replyTo"
      end
    end
  end
end
