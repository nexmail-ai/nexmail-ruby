# frozen_string_literal: true

module Nexmail
  module Tickets
    module Types
      class CreateTicket < Internal::Types::Model
        field :client_id, -> { String }, optional: false, nullable: false, api_name: "clientId"

        field :prompt, -> { String }, optional: false, nullable: false

        field :type, -> { Nexmail::Tickets::Types::CreateTicketType }, optional: true, nullable: false

        field :title, -> { String }, optional: true, nullable: false

        field :subject, -> { String }, optional: true, nullable: false

        field :preview_text, -> { String }, optional: true, nullable: false, api_name: "previewText"

        field :attached_product_ids, -> { Internal::Types::Array[String] }, optional: true, nullable: false, api_name: "attachedProductIds"

        field :section_category, -> { Nexmail::Tickets::Types::CreateTicketSectionCategory }, optional: true, nullable: false, api_name: "sectionCategory"

        field :due_at, -> { String }, optional: true, nullable: false, api_name: "dueAt"

        field :ab_test, -> { Nexmail::Types::TicketAbTestRequest }, optional: true, nullable: false, api_name: "abTest"

        field :external_id, -> { String }, optional: true, nullable: false, api_name: "externalId"
      end
    end
  end
end
