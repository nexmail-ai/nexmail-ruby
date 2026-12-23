# frozen_string_literal: true

module Nexmail
  module Templates
    module Types
      class RunPreflightTemplatesRequest < Internal::Types::Model
        field :client_id, -> { String }, optional: false, nullable: false, api_name: "clientId"

        field :template_id, -> { String }, optional: false, nullable: false, api_name: "templateId"
      end
    end
  end
end
