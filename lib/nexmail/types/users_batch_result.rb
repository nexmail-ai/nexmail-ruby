# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class UsersBatchResult < Internal::Types::Model
      field :users, -> { Internal::Types::Array[Nexmail::Types::UserBatchResult] }, optional: false, nullable: false
    end
  end
end
