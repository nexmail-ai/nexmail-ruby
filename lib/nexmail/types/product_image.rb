# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class ProductImage < Internal::Types::Model
      field :src, -> { String }, optional: false, nullable: false

      field :alt, -> { String }, optional: true, nullable: false
    end
  end
end
