# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class ProfileDetail < Internal::Types::Model
      field :profile_id, -> { String }, optional: false, nullable: false, api_name: "profileId"

      field :email, -> { String }, optional: false, nullable: true

      field :external_id, -> { String }, optional: false, nullable: true, api_name: "externalId"

      field :first_name, -> { String }, optional: false, nullable: true, api_name: "firstName"

      field :last_name, -> { String }, optional: false, nullable: true, api_name: "lastName"

      field :phone, -> { String }, optional: false, nullable: true

      field :source, -> { String }, optional: false, nullable: false

      field :properties, -> { Internal::Types::Hash[String, Object] }, optional: false, nullable: false

      field :consent, -> { Nexmail::Types::ProfileConsentState }, optional: false, nullable: true

      field :suppression, -> { Nexmail::Types::ProfileSuppression }, optional: false, nullable: true

      field :lists, -> { Internal::Types::Array[Nexmail::Types::ProfileListMembership] }, optional: false, nullable: false

      field :created_at, -> { String }, optional: false, nullable: true, api_name: "createdAt"

      field :updated_at, -> { String }, optional: false, nullable: true, api_name: "updatedAt"
    end
  end
end
