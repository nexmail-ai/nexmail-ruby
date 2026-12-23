# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class ProductResponse < Internal::Types::Model
      field :data, -> { Nexmail::Types::Product }, optional: false, nullable: false
    end
  end
end
