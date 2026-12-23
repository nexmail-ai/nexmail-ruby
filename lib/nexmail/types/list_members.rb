# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class ListMembers < Internal::Types::Model
      field :members, -> { Internal::Types::Array[Nexmail::Types::ListMember] }, optional: false, nullable: false

      field :next_cursor, -> { String }, optional: false, nullable: true, api_name: "nextCursor"
    end
  end
end
