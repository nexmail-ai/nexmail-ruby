# frozen_string_literal: true

module Nexmail
  module Knowledge
    module Types
      class KnowledgeEntryCreate < Internal::Types::Model
        field :client_id, -> { String }, optional: false, nullable: false, api_name: "clientId"

        field :type, -> { Nexmail::Knowledge::Types::KnowledgeEntryCreateType }, optional: false, nullable: false

        field :statement, -> { String }, optional: false, nullable: false

        field :tags, -> { Internal::Types::Array[String] }, optional: true, nullable: false

        field :channels, -> { Internal::Types::Array[String] }, optional: true, nullable: false
      end
    end
  end
end
