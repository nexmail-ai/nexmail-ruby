# frozen_string_literal: true

module Nexmail
  module Knowledge
    module Types
      class ListKnowledgeRequest < Internal::Types::Model
        field :client_id, -> { String }, optional: false, nullable: false, api_name: "clientId"

        field :status, -> { Nexmail::Knowledge::Types::ListKnowledgeRequestStatus }, optional: true, nullable: false

        field :type, -> { Nexmail::Knowledge::Types::ListKnowledgeRequestType }, optional: true, nullable: false

        field :search, -> { String }, optional: true, nullable: false

        field :limit, -> { Integer }, optional: true, nullable: false

        field :offset, -> { Integer }, optional: true, nullable: false
      end
    end
  end
end
