# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class ProfilesResponse < Internal::Types::Model
      field :data, -> { Nexmail::Types::Profiles }, optional: false, nullable: false
    end
  end
end
