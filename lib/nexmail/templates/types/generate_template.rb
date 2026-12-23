# frozen_string_literal: true

module Nexmail
  module Templates
    module Types
      class GenerateTemplate < Internal::Types::Model
        field :client_id, -> { String }, optional: false, nullable: false, api_name: "clientId"

        field :prompt, -> { String }, optional: false, nullable: false

        field :name, -> { String }, optional: true, nullable: false

        field :subject, -> { String }, optional: true, nullable: false

        field :preview_text, -> { String }, optional: true, nullable: false, api_name: "previewText"

        field :creative_mode, -> { Nexmail::Templates::Types::GenerateTemplateCreativeMode }, optional: true, nullable: false, api_name: "creativeMode"

        field :attached_product_ids, -> { Internal::Types::Array[String] }, optional: true, nullable: false, api_name: "attachedProductIds"

        field :on_unresolved, -> { Nexmail::Templates::Types::GenerateTemplateOnUnresolved }, optional: true, nullable: false, api_name: "onUnresolved"

        field :external_id, -> { String }, optional: true, nullable: false, api_name: "externalId"
      end
    end
  end
end
