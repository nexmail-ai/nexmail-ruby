# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class CreateListResponse < Internal::Types::Model
      field :data, -> { Nexmail::Types::CreateListResult }, optional: false, nullable: false
    end
  end
end
