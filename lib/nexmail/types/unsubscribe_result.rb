# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class UnsubscribeResult < Internal::Types::Model
      field :status, -> { Nexmail::Types::UnsubscribeStatus }, optional: false, nullable: false
    end
  end
end
