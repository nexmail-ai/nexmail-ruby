# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class EstimateChannels < Internal::Types::Model
      field :push, -> { Nexmail::Types::PushEstimate }, optional: true, nullable: false

      field :email, -> { Nexmail::Types::EmailEstimate }, optional: true, nullable: false
    end
  end
end
