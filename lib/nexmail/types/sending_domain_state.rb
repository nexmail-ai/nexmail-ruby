# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class SendingDomainState < Internal::Types::Model
      field :sending_domain, -> { Nexmail::Types::SendingDomain }, optional: false, nullable: true, api_name: "sendingDomain"
    end
  end
end
