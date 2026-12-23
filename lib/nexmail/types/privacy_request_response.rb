# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class PrivacyRequestResponse < Internal::Types::Model
      field :data, -> { Nexmail::Types::PrivacyRequest }, optional: false, nullable: false
    end
  end
end
