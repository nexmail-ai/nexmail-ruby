# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class OmnichannelDraftPath < Internal::Types::Model
      field :esp_message_id, -> { String }, optional: false, nullable: false, api_name: "espMessageId"

      field :name, -> { String }, optional: false, nullable: false

      field :nexmail_template_id, -> { String }, optional: false, nullable: true, api_name: "nexmailTemplateId"

      field :include_audience_ids, -> { Internal::Types::Array[String] }, optional: false, nullable: false, api_name: "includeAudienceIds"

      field :exclude_audience_ids, -> { Internal::Types::Array[String] }, optional: false, nullable: false, api_name: "excludeAudienceIds"
    end
  end
end
