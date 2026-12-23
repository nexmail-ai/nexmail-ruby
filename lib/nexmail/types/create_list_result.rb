# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class CreateListResult < Internal::Types::Model
      field :list, -> { Nexmail::Types::SubscriberList }, optional: false, nullable: false

      field :created, -> { Internal::Types::Boolean }, optional: false, nullable: false
    end
  end
end
