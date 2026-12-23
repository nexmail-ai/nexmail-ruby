# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class TicketAbTestResult < Internal::Types::Model
      field :status, -> { Nexmail::Types::TicketAbTestResultStatus }, optional: false, nullable: false

      field :decided_at, -> { String }, optional: true, nullable: true, api_name: "decidedAt"

      field :decided_by, -> { Nexmail::Types::TicketAbTestResultDecidedBy }, optional: true, nullable: true, api_name: "decidedBy"

      field :criteria, -> { String }, optional: true, nullable: true

      field :winner, -> { Nexmail::Types::TicketAbTestWinner }, optional: true, nullable: true

      field :arms, -> { Internal::Types::Array[Nexmail::Types::TicketAbTestResultArm] }, optional: false, nullable: false
    end
  end
end
