# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class UserResponse < Internal::Types::Model
      field :data, -> { Nexmail::Types::User }, optional: false, nullable: false
    end
  end
end
