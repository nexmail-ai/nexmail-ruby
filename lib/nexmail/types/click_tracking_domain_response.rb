# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class ClickTrackingDomainResponse < Internal::Types::Model
      field :data, -> { Nexmail::Types::ClickTrackingDomainResult }, optional: false, nullable: false
    end
  end
end
