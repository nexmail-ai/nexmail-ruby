# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class ProfilePropertiesResponse < Internal::Types::Model
      field :data, -> { Nexmail::Types::ProfilePropertiesResult }, optional: false, nullable: false
    end
  end
end
