# frozen_string_literal: true

module Nexmail
  module Lists
    module Types
      class CreateList < Internal::Types::Model
        field :client_id, -> { String }, optional: false, nullable: false, api_name: "clientId"

        field :name, -> { String }, optional: false, nullable: false

        field :double_opt_in, -> { Internal::Types::Boolean }, optional: true, nullable: false, api_name: "doubleOptIn"

        field :open_to_forms, -> { Internal::Types::Boolean }, optional: true, nullable: false, api_name: "openToForms"
      end
    end
  end
end
