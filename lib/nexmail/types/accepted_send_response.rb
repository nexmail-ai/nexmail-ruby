# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class AcceptedSendResponse < Internal::Types::Model
      field :data, -> { Nexmail::Types::AcceptedSend }, optional: false, nullable: false
    end
  end
end
