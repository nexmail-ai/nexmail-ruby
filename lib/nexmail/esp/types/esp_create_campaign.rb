# frozen_string_literal: true

module Nexmail
  module Esp
    module Types
      class EspCreateCampaign < Internal::Types::Model
        field :client_id, -> { String }, optional: false, nullable: false, api_name: "clientId"

        field :template_id, -> { String }, optional: false, nullable: false, api_name: "templateId"

        field :esp_provider, -> { String }, optional: true, nullable: false, api_name: "espProvider"

        field :subject, -> { String }, optional: false, nullable: false

        field :preview_text, -> { String }, optional: true, nullable: false, api_name: "previewText"

        field :from_name, -> { String }, optional: false, nullable: false, api_name: "fromName"

        field :from_email, -> { String }, optional: false, nullable: false, api_name: "fromEmail"

        field :reply_to, -> { String }, optional: true, nullable: false, api_name: "replyTo"

        field :include_audience_ids, -> { Internal::Types::Array[String] }, optional: false, nullable: false, api_name: "includeAudienceIds"

        field :exclude_audience_ids, -> { Internal::Types::Array[String] }, optional: true, nullable: false, api_name: "excludeAudienceIds"

        field :send_time_option, -> { Nexmail::Esp::Types::EspCreateCampaignSendTimeOption }, optional: false, nullable: false, api_name: "sendTimeOption"

        field :scheduled_at, -> { String }, optional: true, nullable: false, api_name: "scheduledAt"

        field :throttle_percentage, -> { Float }, optional: true, nullable: false, api_name: "throttlePercentage"

        field :campaign_name, -> { String }, optional: true, nullable: false, api_name: "campaignName"

        field :publish_after_create, -> { Internal::Types::Boolean }, optional: true, nullable: false, api_name: "publishAfterCreate"

        field :use_smart_sending, -> { Internal::Types::Boolean }, optional: true, nullable: false, api_name: "useSmartSending"

        field :editor_type, -> { Nexmail::Esp::Types::EspCreateCampaignEditorType }, optional: true, nullable: false, api_name: "editorType"

        field :compliance_footer, -> { Nexmail::Esp::Types::EspCreateCampaignComplianceFooter }, optional: true, nullable: false, api_name: "complianceFooter"

        field :campaign_format, -> { Nexmail::Esp::Types::EspCreateCampaignCampaignFormat }, optional: true, nullable: false, api_name: "campaignFormat"

        field :audience_paths, -> { Internal::Types::Array[Nexmail::Types::CampaignAudiencePath] }, optional: true, nullable: false, api_name: "audiencePaths"
      end
    end
  end
end
