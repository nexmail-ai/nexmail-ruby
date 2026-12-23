# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class ProfileSuppressResult < Internal::Types::Model
      field :status, -> { Nexmail::Types::SuppressStatus }, optional: false, nullable: false

      field :reason, -> { Nexmail::Types::SuppressionReason }, optional: false, nullable: false
    end
  end
end
