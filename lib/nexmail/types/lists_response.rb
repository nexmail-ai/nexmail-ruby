# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class ListsResponse < Internal::Types::Model
      field :data, -> { Nexmail::Types::Lists }, optional: false, nullable: false
    end
  end
end
