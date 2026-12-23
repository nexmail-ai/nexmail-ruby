# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class AcceptedSendsResponse < Internal::Types::Model
      field :data, -> { Nexmail::Types::AcceptedSends }, optional: false, nullable: false
    end
  end
end
