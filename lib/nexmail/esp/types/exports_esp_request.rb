# frozen_string_literal: true

module Nexmail
  module Esp
    module Types
      class ExportsEspRequest < Internal::Types::Model
        field :client_id, -> { String }, optional: false, nullable: false, api_name: "clientId"

        field :template_id, -> { String }, optional: true, nullable: false, api_name: "templateId"
      end
    end
  end
end
