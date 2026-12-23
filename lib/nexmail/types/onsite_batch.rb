# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class OnsiteBatch < Internal::Types::Model
      field :k, -> { String }, optional: false, nullable: false

      field :batch, -> { Internal::Types::Array[Nexmail::Types::OnsiteMessage] }, optional: false, nullable: false

      field :consent, -> { Internal::Types::Boolean }, optional: true, nullable: false

      field :wd, -> { Internal::Types::Boolean }, optional: true, nullable: false
    end
  end
end
