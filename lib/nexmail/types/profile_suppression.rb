# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class ProfileSuppression < Internal::Types::Model
      field :reason, -> { Nexmail::Types::SuppressionReason }, optional: false, nullable: false

      field :scope, -> { Nexmail::Types::SuppressionScope }, optional: false, nullable: false
    end
  end
end
