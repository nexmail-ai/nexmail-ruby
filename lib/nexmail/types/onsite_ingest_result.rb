# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class OnsiteIngestResult < Internal::Types::Model
      field :accepted, -> { Float }, optional: false, nullable: false

      field :duplicates, -> { Float }, optional: false, nullable: false

      field :dropped, -> { Nexmail::Types::OnsiteIngestResultDropped }, optional: false, nullable: true

      field :rejected, -> { Internal::Types::Array[Nexmail::Types::OnsiteRejectedMessage] }, optional: false, nullable: false

      field :known, -> { Internal::Types::Boolean }, optional: false, nullable: false
    end
  end
end
