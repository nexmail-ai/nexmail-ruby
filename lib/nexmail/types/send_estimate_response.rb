# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class SendEstimateResponse < Internal::Types::Model
      field :data, -> { Nexmail::Types::SendEstimate }, optional: false, nullable: false
    end
  end
end
