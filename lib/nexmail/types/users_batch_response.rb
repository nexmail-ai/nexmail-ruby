# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class UsersBatchResponse < Internal::Types::Model
      field :data, -> { Nexmail::Types::UsersBatchResult }, optional: false, nullable: false
    end
  end
end
