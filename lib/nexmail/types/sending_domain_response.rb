# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class SendingDomainResponse < Internal::Types::Model
      field :data, -> { Nexmail::Types::SendingDomainState }, optional: false, nullable: false
    end
  end
end
