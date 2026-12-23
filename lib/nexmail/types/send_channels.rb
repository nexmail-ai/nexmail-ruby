# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class SendChannels < Internal::Types::Model
      field :push, -> { Nexmail::Types::PushTotals }, optional: true, nullable: false

      field :email, -> { Nexmail::Types::EmailTotals }, optional: true, nullable: false
    end
  end
end
