# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class TicketAbTestVariantB < Internal::Types::Model
      field :subject_line, -> { String }, optional: true, nullable: true, api_name: "subjectLine"

      field :preview_text, -> { String }, optional: true, nullable: true, api_name: "previewText"

      field :design_direction, -> { String }, optional: true, nullable: true, api_name: "designDirection"
    end
  end
end
