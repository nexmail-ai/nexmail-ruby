# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class SubscribeResponse < Internal::Types::Model
      field :data, -> { Nexmail::Types::SubscribeResult }, optional: false, nullable: false
    end
  end
end
