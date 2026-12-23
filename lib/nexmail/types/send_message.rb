# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class SendMessage < Internal::Types::Model
      field :to, -> { Nexmail::Types::SendMessageTo }, optional: false, nullable: false

      field :push, -> { Nexmail::Types::MessagePush }, optional: true, nullable: false

      field :email, -> { Nexmail::Types::MessageEmail }, optional: true, nullable: false

      field :deliver, -> { Nexmail::Types::SendMessageDeliver }, optional: true, nullable: false

      field :tags, -> { Internal::Types::Hash[String, String] }, optional: true, nullable: false

      field :sensitive, -> { Internal::Types::Boolean }, optional: true, nullable: false
    end
  end
end
