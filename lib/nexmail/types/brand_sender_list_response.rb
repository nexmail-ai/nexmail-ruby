# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class BrandSenderListResponse < Internal::Types::Model
      field :senders, -> { Internal::Types::Array[Nexmail::Types::BrandSender] }, optional: false, nullable: false
    end
  end
end
