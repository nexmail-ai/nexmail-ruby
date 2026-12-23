# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class ProfileDetailResponse < Internal::Types::Model
      field :data, -> { Nexmail::Types::ProfileDetail }, optional: false, nullable: false
    end
  end
end
