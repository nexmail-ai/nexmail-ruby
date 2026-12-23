# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class BrandResponse < Internal::Types::Model
      field :data, -> { Nexmail::Types::Brand }, optional: false, nullable: false
    end
  end
end
