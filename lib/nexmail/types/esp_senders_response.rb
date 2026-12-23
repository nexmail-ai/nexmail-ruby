# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class EspSendersResponse < Internal::Types::Model
      field :data, -> { Nexmail::Types::BrandSenderListResponse }, optional: false, nullable: false
    end
  end
end
