# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class EspExportList < Internal::Types::Model
      field :data, -> { Internal::Types::Array[Nexmail::Types::EspExportRecord] }, optional: false, nullable: false

      field :total, -> { Float }, optional: false, nullable: false
    end
  end
end
