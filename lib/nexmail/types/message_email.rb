# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class MessageEmail < Internal::Types::Model
      field :subject, -> { String }, optional: true, nullable: false

      field :template_id, -> { String }, optional: true, nullable: false, api_name: "templateId"

      field :html, -> { String }, optional: true, nullable: false

      field :text, -> { String }, optional: true, nullable: false

      field :data, -> { Internal::Types::Hash[String, Object] }, optional: true, nullable: false

      field :from_name, -> { String }, optional: true, nullable: false, api_name: "fromName"

      field :reply_to, -> { String }, optional: true, nullable: false, api_name: "replyTo"

      field :track_clicks, -> { Internal::Types::Boolean }, optional: true, nullable: false, api_name: "trackClicks"
    end
  end
end
