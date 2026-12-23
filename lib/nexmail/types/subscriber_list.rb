# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class SubscriberList < Internal::Types::Model
      field :id, -> { String }, optional: false, nullable: false

      field :name, -> { String }, optional: false, nullable: false

      field :member_count, -> { Float }, optional: false, nullable: false, api_name: "memberCount"

      field :double_opt_in, -> { Internal::Types::Boolean }, optional: false, nullable: false, api_name: "doubleOptIn"

      field :open_to_forms, -> { Internal::Types::Boolean }, optional: false, nullable: false, api_name: "openToForms"
    end
  end
end
