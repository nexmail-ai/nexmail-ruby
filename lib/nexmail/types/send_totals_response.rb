# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class SendTotalsResponse < Internal::Types::Model
      field :data, -> { Nexmail::Types::SendTotals }, optional: false, nullable: false
    end
  end
end
