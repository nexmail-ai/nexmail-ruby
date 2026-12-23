# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class Profiles < Internal::Types::Model
      field :profiles, -> { Internal::Types::Array[Nexmail::Types::ProfileDetail] }, optional: false, nullable: false
    end
  end
end
