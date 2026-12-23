# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class ProfileUnsubscribeResult < Internal::Types::Model
      field :status, -> { Nexmail::Types::ProfileUnsubscribeStatus }, optional: false, nullable: false

      field :lists_left, -> { Float }, optional: false, nullable: false, api_name: "listsLeft"
    end
  end
end
