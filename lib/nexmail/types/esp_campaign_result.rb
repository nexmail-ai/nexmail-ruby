# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class EspCampaignResult < Internal::Types::Model
      field :success, -> { Internal::Types::Boolean }, optional: false, nullable: false

      field :esp_campaign_id, -> { String }, optional: false, nullable: false, api_name: "espCampaignId"

      field :esp_provider, -> { String }, optional: false, nullable: false, api_name: "espProvider"

      field :status, -> { String }, optional: false, nullable: false

      field :created_at, -> { String }, optional: false, nullable: false, api_name: "createdAt"

      field :edit_url, -> { String }, optional: true, nullable: false, api_name: "editUrl"
    end
  end
end
