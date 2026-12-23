# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class SendTotals < Internal::Types::Model
      field :id, -> { String }, optional: false, nullable: false

      field :created_at, -> { String }, optional: false, nullable: false, api_name: "createdAt"

      field :channels, -> { Nexmail::Types::SendChannels }, optional: false, nullable: false
    end
  end
end
