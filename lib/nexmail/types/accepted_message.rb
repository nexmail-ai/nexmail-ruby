# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class AcceptedMessage < Internal::Types::Model
      field :id, -> { String }, optional: false, nullable: false

      field :channel, -> { Nexmail::Types::AcceptedMessageChannel }, optional: false, nullable: false

      field :status, -> { Nexmail::Types::AcceptedMessageStatus }, optional: false, nullable: false

      field :to, -> { String }, optional: false, nullable: false

      field :user_id, -> { String }, optional: false, nullable: true, api_name: "userId"

      field :error, -> { Nexmail::Types::MessageError }, optional: true, nullable: false
    end
  end
end
