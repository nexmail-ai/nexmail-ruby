# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class ListMembersResponse < Internal::Types::Model
      field :data, -> { Nexmail::Types::ListMembers }, optional: false, nullable: false
    end
  end
end
