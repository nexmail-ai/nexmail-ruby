# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class ClickTrackingState < Internal::Types::Model
      field :available, -> { Internal::Types::Boolean }, optional: false, nullable: false

      field :cname_target, -> { String }, optional: false, nullable: true, api_name: "cnameTarget"

      field :sending_domain, -> { String }, optional: false, nullable: true, api_name: "sendingDomain"

      field :sending_domain_verified, -> { Internal::Types::Boolean }, optional: false, nullable: false, api_name: "sendingDomainVerified"

      field :suggested_hostname, -> { String }, optional: false, nullable: true, api_name: "suggestedHostname"

      field :tracking_domain_in_use, -> { String }, optional: false, nullable: true, api_name: "trackingDomainInUse"

      field :domain, -> { Nexmail::Types::ClickTrackingDomain }, optional: false, nullable: true
    end
  end
end
