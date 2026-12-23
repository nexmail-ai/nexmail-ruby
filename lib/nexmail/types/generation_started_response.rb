# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class GenerationStartedResponse < Internal::Types::Model
      field :data, -> { Nexmail::Types::GenerationStarted }, optional: false, nullable: false
    end
  end
end
