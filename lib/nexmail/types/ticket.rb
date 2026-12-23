# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class Ticket < Internal::Types::Model
      field :id, -> { String }, optional: false, nullable: false

      field :external_id, -> { String }, optional: true, nullable: true, api_name: "externalId"

      field :type, -> { Nexmail::Types::TicketType }, optional: false, nullable: false

      field :status, -> { Nexmail::Types::TicketStatus }, optional: false, nullable: false

      field :blocked, -> { Internal::Types::Boolean }, optional: false, nullable: false

      field :blocked_reason, -> { String }, optional: true, nullable: true, api_name: "blockedReason"

      field :title, -> { String }, optional: true, nullable: true

      field :brief, -> { String }, optional: true, nullable: true

      field :section_category, -> { Nexmail::Types::TicketSectionCategory }, optional: true, nullable: true, api_name: "sectionCategory"

      field :template_id, -> { String }, optional: true, nullable: true, api_name: "templateId"

      field :open_round_number, -> { Float }, optional: true, nullable: true, api_name: "openRoundNumber"

      field :due_at, -> { String }, optional: true, nullable: true, api_name: "dueAt"

      field :send_at, -> { String }, optional: true, nullable: true, api_name: "sendAt"

      field :created_at, -> { String }, optional: true, nullable: true, api_name: "createdAt"

      field :updated_at, -> { String }, optional: true, nullable: true, api_name: "updatedAt"

      field :ab_test, -> { Nexmail::Types::TicketAbTest }, optional: true, nullable: true, api_name: "abTest"

      field :variants, -> { Internal::Types::Array[Nexmail::Types::TicketVariant] }, optional: false, nullable: false
    end
  end
end
