# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class GenerationStarted < Internal::Types::Model
      field :template_id, -> { String }, optional: true, nullable: true, api_name: "templateId"

      field :generation_id, -> { String }, optional: false, nullable: false, api_name: "generationId"

      field :ticket_id, -> { String }, optional: false, nullable: false, api_name: "ticketId"

      field :status, -> { Nexmail::Types::GenerationStartedStatus }, optional: false, nullable: false
    end
  end
end
