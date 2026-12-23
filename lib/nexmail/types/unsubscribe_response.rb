# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class UnsubscribeResponse < Internal::Types::Model
      field :data, -> { Nexmail::Types::UnsubscribeResult }, optional: false, nullable: false
    end
  end
end
