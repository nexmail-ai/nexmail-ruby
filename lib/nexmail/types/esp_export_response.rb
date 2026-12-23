# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class EspExportResponse < Internal::Types::Model
      field :data, -> { Nexmail::Types::EspExportResult }, optional: false, nullable: false
    end
  end
end
