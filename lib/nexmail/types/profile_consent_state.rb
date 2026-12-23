# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class ProfileConsentState < Internal::Types::Model
      field :state, -> { String }, optional: false, nullable: false

      field :opt_in_level, -> { String }, optional: false, nullable: true, api_name: "optInLevel"

      field :updated_at, -> { String }, optional: false, nullable: true, api_name: "updatedAt"
    end
  end
end
