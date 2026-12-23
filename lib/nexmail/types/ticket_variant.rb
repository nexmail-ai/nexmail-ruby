# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class TicketVariant < Internal::Types::Model
      field :template_id, -> { String }, optional: false, nullable: false, api_name: "templateId"

      field :position, -> { Float }, optional: false, nullable: false

      field :letter, -> { String }, optional: false, nullable: false
    end
  end
end
