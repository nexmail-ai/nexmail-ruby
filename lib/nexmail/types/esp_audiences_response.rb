# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class EspAudiencesResponse < Internal::Types::Model
      field :data, -> { Nexmail::Types::EspAudiences }, optional: false, nullable: false
    end
  end
end
