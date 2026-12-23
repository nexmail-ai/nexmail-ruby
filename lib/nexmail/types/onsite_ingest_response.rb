# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class OnsiteIngestResponse < Internal::Types::Model
      field :data, -> { Nexmail::Types::OnsiteIngestResult }, optional: false, nullable: false
    end
  end
end
