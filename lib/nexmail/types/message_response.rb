# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class MessageResponse < Internal::Types::Model
      field :data, -> { Nexmail::Types::Message }, optional: false, nullable: false
    end
  end
end
