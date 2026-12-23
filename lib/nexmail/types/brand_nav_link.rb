# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class BrandNavLink < Internal::Types::Model
      field :title, -> { String }, optional: false, nullable: false

      field :url, -> { String }, optional: false, nullable: false

      field :type, -> { Internal::Types::Hash[String, Object] }, optional: true, nullable: true
    end
  end
end
