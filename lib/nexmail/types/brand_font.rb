# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class BrandFont < Internal::Types::Model
      field :family, -> { String }, optional: false, nullable: false

      field :role, -> { Internal::Types::Hash[String, Object] }, optional: true, nullable: true

      field :weight, -> { Internal::Types::Hash[String, Object] }, optional: true, nullable: true
    end
  end
end
