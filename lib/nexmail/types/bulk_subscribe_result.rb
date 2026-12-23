# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class BulkSubscribeResult < Internal::Types::Model
      field :results, -> { Internal::Types::Array[Nexmail::Types::BulkSubscribeResultItem] }, optional: false, nullable: false
    end
  end
end
