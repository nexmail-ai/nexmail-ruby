# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class Lists < Internal::Types::Model
      field :lists, -> { Internal::Types::Array[Nexmail::Types::SubscriberList] }, optional: false, nullable: false
    end
  end
end
