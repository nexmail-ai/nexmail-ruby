# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class ProfileResponse < Internal::Types::Model
      field :data, -> { Nexmail::Types::ProfileResult }, optional: false, nullable: false
    end
  end
end
