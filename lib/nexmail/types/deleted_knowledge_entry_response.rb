# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class DeletedKnowledgeEntryResponse < Internal::Types::Model
      field :deleted, -> { Internal::Types::Boolean }, optional: false, nullable: false

      field :id, -> { String }, optional: false, nullable: false
    end
  end
end
