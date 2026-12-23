# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class MessageError < Internal::Types::Model
      field :code, -> { String }, optional: false, nullable: false

      field :message, -> { String }, optional: false, nullable: true
    end
  end
end
