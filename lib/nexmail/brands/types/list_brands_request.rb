# frozen_string_literal: true

module Nexmail
  module Brands
    module Types
      class ListBrandsRequest < Internal::Types::Model
        field :limit, -> { Integer }, optional: true, nullable: false

        field :offset, -> { Integer }, optional: true, nullable: false
      end
    end
  end
end
