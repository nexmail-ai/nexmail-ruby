# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class BulkSubscribeResponse < Internal::Types::Model
      field :data, -> { Nexmail::Types::BulkSubscribeResult }, optional: false, nullable: false
    end
  end
end
