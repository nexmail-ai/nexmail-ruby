# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class PreflightResult < Internal::Types::Model
      field :passed, -> { Internal::Types::Boolean }, optional: false, nullable: false

      field :status, -> { Nexmail::Types::PreflightResultStatus }, optional: false, nullable: false

      field :summary, -> { Nexmail::Types::PreflightSummary }, optional: false, nullable: false

      field :findings, -> { Internal::Types::Array[Nexmail::Types::PreflightFinding] }, optional: false, nullable: false
    end
  end
end
