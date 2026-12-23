# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class OnsiteRejectedMessage < Internal::Types::Model
      field :message_id, -> { String }, optional: false, nullable: false, api_name: "messageId"

      field :reason, -> { String }, optional: false, nullable: false
    end
  end
end
