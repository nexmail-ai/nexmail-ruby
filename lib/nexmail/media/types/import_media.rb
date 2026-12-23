# frozen_string_literal: true

module Nexmail
  module Media
    module Types
      class ImportMedia < Internal::Types::Model
        field :client_id, -> { String }, optional: false, nullable: false, api_name: "clientId"

        field :url, -> { String }, optional: false, nullable: false

        field :title, -> { String }, optional: true, nullable: false

        field :category, -> { String }, optional: true, nullable: false

        field :tags, -> { Internal::Types::Array[String] }, optional: true, nullable: false
      end
    end
  end
end
