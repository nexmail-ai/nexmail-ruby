# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class ProfileUnsubscribeResponse < Internal::Types::Model
      field :data, -> { Nexmail::Types::ProfileUnsubscribeResult }, optional: false, nullable: false
    end
  end
end
