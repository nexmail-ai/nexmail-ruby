# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class CampaignAudiencePath < Internal::Types::Model
      field :name, -> { String }, optional: true, nullable: false

      field :include_audience_ids, -> { Internal::Types::Array[String] }, optional: false, nullable: false, api_name: "includeAudienceIds"

      field :exclude_audience_ids, -> { Internal::Types::Array[String] }, optional: true, nullable: false, api_name: "excludeAudienceIds"

      field :template_id, -> { String }, optional: true, nullable: false, api_name: "templateId"

      field :subject, -> { String }, optional: true, nullable: false

      field :preview_text, -> { String }, optional: true, nullable: false, api_name: "previewText"
    end
  end
end
