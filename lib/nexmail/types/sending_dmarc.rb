# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class SendingDmarc < Internal::Types::Model
      field :status, -> { Nexmail::Types::SendingDmarcStatus }, optional: false, nullable: false

      field :parent_domain, -> { String }, optional: false, nullable: true, api_name: "parentDomain"

      field :checked_at, -> { String }, optional: false, nullable: true, api_name: "checkedAt"
    end
  end
end
