# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class PrivacyRequest < Internal::Types::Model
      field :request_id, -> { String }, optional: false, nullable: false, api_name: "requestId"

      field :status, -> { Nexmail::Types::PrivacyRequestStatus }, optional: false, nullable: false

      field :profiles_deleted, -> { Float }, optional: false, nullable: false, api_name: "profilesDeleted"

      field :created_at, -> { String }, optional: false, nullable: false, api_name: "createdAt"

      field :events_deleted_at, -> { String }, optional: false, nullable: true, api_name: "eventsDeletedAt"

      field :completed_at, -> { String }, optional: false, nullable: true, api_name: "completedAt"
    end
  end
end
