# frozen_string_literal: true

module Nexmail
  module Templates
    module Types
      class EditTemplate < Internal::Types::Model
        field :client_id, -> { String }, optional: false, nullable: false, api_name: "clientId"

        field :template_id, -> { String }, optional: false, nullable: false, api_name: "templateId"

        field :prompt, -> { String }, optional: false, nullable: false

        field :name, -> { String }, optional: true, nullable: false

        field :subject, -> { String }, optional: true, nullable: false

        field :preview_text, -> { String }, optional: true, nullable: false, api_name: "previewText"

        field :attached_product_ids, -> { Internal::Types::Array[String] }, optional: true, nullable: false, api_name: "attachedProductIds"

        field :on_unresolved, -> { Nexmail::Templates::Types::EditTemplateOnUnresolved }, optional: true, nullable: false, api_name: "onUnresolved"
      end
    end
  end
end
