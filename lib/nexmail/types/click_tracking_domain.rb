# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class ClickTrackingDomain < Internal::Types::Model
      field :hostname, -> { String }, optional: false, nullable: false

      field :sending_domain, -> { String }, optional: false, nullable: false, api_name: "sendingDomain"

      field :status, -> { Nexmail::Types::ClickTrackingDomainStatus }, optional: false, nullable: false

      field :record, -> { Nexmail::Types::ClickTrackingRecord }, optional: false, nullable: false

      field :progress, -> { Nexmail::Types::ClickTrackingProgress }, optional: false, nullable: false

      field :problem, -> { Nexmail::Types::ClickTrackingDomainProblem }, optional: false, nullable: true

      field :last_error, -> { String }, optional: false, nullable: true, api_name: "lastError"

      field :last_checked_at, -> { String }, optional: false, nullable: true, api_name: "lastCheckedAt"

      field :activated_at, -> { String }, optional: false, nullable: true, api_name: "activatedAt"

      field :failed_at, -> { String }, optional: false, nullable: true, api_name: "failedAt"

      field :created_at, -> { String }, optional: false, nullable: false, api_name: "createdAt"
    end
  end
end
