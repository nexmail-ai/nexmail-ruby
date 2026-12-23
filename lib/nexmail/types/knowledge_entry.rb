# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class KnowledgeEntry < Internal::Types::Model
      field :id, -> { String }, optional: false, nullable: false

      field :type, -> { Nexmail::Types::KnowledgeEntryType }, optional: false, nullable: false

      field :statement, -> { String }, optional: false, nullable: false

      field :status, -> { Nexmail::Types::KnowledgeEntryStatus }, optional: false, nullable: false

      field :source, -> { String }, optional: false, nullable: false

      field :tags, -> { Internal::Types::Array[String] }, optional: false, nullable: false

      field :channels, -> { Internal::Types::Array[String] }, optional: false, nullable: false

      field :created_at, -> { String }, optional: false, nullable: false, api_name: "createdAt"

      field :updated_at, -> { String }, optional: false, nullable: false, api_name: "updatedAt"
    end
  end
end
