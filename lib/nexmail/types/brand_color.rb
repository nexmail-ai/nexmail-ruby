# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class BrandColor < Internal::Types::Model
      field :hex, -> { String }, optional: false, nullable: false

      field :role, -> { Internal::Types::Hash[String, Object] }, optional: true, nullable: true

      field :name, -> { Internal::Types::Hash[String, Object] }, optional: true, nullable: true
    end
  end
end
