# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class TicketAbTest < Internal::Types::Model
      field :axis, -> { Nexmail::Types::TicketAbTestAxis }, optional: false, nullable: false

      field :hypothesis, -> { String }, optional: false, nullable: false

      field :variant_b, -> { Nexmail::Types::TicketAbTestVariantB }, optional: false, nullable: false, api_name: "variantB"

      field :result, -> { Nexmail::Types::TicketAbTestResult }, optional: true, nullable: true
    end
  end
end
