# frozen_string_literal: true

module Nexmail
  module Esp
    module Types
      class EspAddOmnichannelPath < Internal::Types::Model
        field :client_id, -> { String }, optional: false, nullable: false, api_name: "clientId"

        field :esp_campaign_id, -> { String }, optional: false, nullable: false, api_name: "espCampaignId"

        field :esp_provider, -> { String }, optional: true, nullable: false, api_name: "espProvider"

        field :template_id, -> { String }, optional: false, nullable: false, api_name: "templateId"

        field :name, -> { String }, optional: true, nullable: false

        field :subject, -> { String }, optional: true, nullable: false

        field :preview_text, -> { String }, optional: true, nullable: false, api_name: "previewText"

        field :include_audience_ids, -> { Internal::Types::Array[String] }, optional: false, nullable: false, api_name: "includeAudienceIds"

        field :exclude_audience_ids, -> { Internal::Types::Array[String] }, optional: true, nullable: false, api_name: "excludeAudienceIds"

        field :editor_type, -> { Nexmail::Esp::Types::EspAddOmnichannelPathEditorType }, optional: true, nullable: false, api_name: "editorType"

        field :compliance_footer, -> { Nexmail::Esp::Types::EspAddOmnichannelPathComplianceFooter }, optional: true, nullable: false, api_name: "complianceFooter"

        field :mode, -> { Nexmail::Esp::Types::EspAddOmnichannelPathMode }, optional: true, nullable: false
      end
    end
  end
end
