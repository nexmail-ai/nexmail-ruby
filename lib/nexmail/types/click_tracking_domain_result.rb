# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class ClickTrackingDomainResult < Internal::Types::Model
      field :domain, -> { Nexmail::Types::ClickTrackingDomain }, optional: false, nullable: false
    end
  end
end
