# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class Message < Internal::Types::Model
      field :id, -> { String }, optional: false, nullable: false

      field :send_id, -> { String }, optional: false, nullable: false, api_name: "sendId"

      field :channel, -> { Nexmail::Types::MessageChannel }, optional: false, nullable: false

      field :status, -> { Nexmail::Types::MessageStatus }, optional: false, nullable: false

      field :to, -> { String }, optional: false, nullable: false

      field :user_id, -> { String }, optional: false, nullable: true, api_name: "userId"

      field :template_id, -> { String }, optional: false, nullable: true, api_name: "templateId"

      field :subject, -> { String }, optional: false, nullable: true

      field :tags, -> { Internal::Types::Hash[String, String] }, optional: false, nullable: false

      field :error, -> { Nexmail::Types::MessageError }, optional: false, nullable: true

      field :devices, -> { Internal::Types::Array[Nexmail::Types::MessageDevice] }, optional: false, nullable: true

      field :created_at, -> { String }, optional: false, nullable: false, api_name: "createdAt"

      field :sent_at, -> { String }, optional: false, nullable: true, api_name: "sentAt"

      field :delivered_at, -> { String }, optional: false, nullable: true, api_name: "deliveredAt"

      field :first_opened_at, -> { String }, optional: false, nullable: true, api_name: "firstOpenedAt"

      field :first_clicked_at, -> { String }, optional: false, nullable: true, api_name: "firstClickedAt"
    end
  end
end
