# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class UserProblem < Internal::Types::Model
      field :code, -> { String }, optional: false, nullable: false

      field :message, -> { String }, optional: false, nullable: false
    end
  end
end
