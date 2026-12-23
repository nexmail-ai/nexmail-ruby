# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class MessagePush < Internal::Types::Model
      field :title, -> { String }, optional: true, nullable: false

      field :body, -> { String }, optional: false, nullable: false

      field :url, -> { String }, optional: true, nullable: false

      field :image_url, -> { String }, optional: true, nullable: false, api_name: "imageUrl"

      field :data, -> { Internal::Types::Hash[String, Object] }, optional: true, nullable: false

      field :badge, -> { Nexmail::Types::MessagePushBadge }, optional: true, nullable: false

      field :collapse_id, -> { String }, optional: true, nullable: false, api_name: "collapseId"

      field :ttl_seconds, -> { Float }, optional: true, nullable: false, api_name: "ttlSeconds"
    end
  end
end
