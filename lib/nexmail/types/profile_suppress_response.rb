# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class ProfileSuppressResponse < Internal::Types::Model
      field :data, -> { Nexmail::Types::ProfileSuppressResult }, optional: false, nullable: false
    end
  end
end
