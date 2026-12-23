# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class MessageTo < Internal::Types::Model
      field :email, -> { String }, optional: true, nullable: false

      field :user_id, -> { String }, optional: true, nullable: false, api_name: "userId"
    end
  end
end
