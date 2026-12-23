# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class OmnichannelDraft < Internal::Types::Model
      field :esp_campaign_id, -> { String }, optional: false, nullable: false, api_name: "espCampaignId"

      field :name, -> { String }, optional: false, nullable: false

      field :created_at, -> { String }, optional: false, nullable: false, api_name: "createdAt"

      field :edit_url, -> { String }, optional: false, nullable: true, api_name: "editUrl"

      field :paths, -> { Internal::Types::Array[Nexmail::Types::OmnichannelDraftPath] }, optional: false, nullable: false
    end
  end
end
