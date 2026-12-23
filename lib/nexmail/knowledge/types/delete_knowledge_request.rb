# frozen_string_literal: true

module Nexmail
  module Knowledge
    module Types
      class DeleteKnowledgeRequest < Internal::Types::Model
        field :client_id, -> { String }, optional: false, nullable: false, api_name: "clientId"

        field :entry_id, -> { String }, optional: false, nullable: false, api_name: "entryId"
      end
    end
  end
end
