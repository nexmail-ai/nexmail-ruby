# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class AddOmnichannelPathResponse < Internal::Types::Model
      field :success, -> { Internal::Types::Boolean }, optional: false, nullable: false

      field :esp_campaign_id, -> { String }, optional: false, nullable: false, api_name: "espCampaignId"

      field :esp_message_id, -> { String }, optional: false, nullable: false, api_name: "espMessageId"

      field :edit_url, -> { String }, optional: true, nullable: false, api_name: "editUrl"
    end
  end
end
