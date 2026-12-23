# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class SendTestDeliveryResponse < Internal::Types::Model
      field :queued, -> { Float }, optional: false, nullable: false
    end
  end
end
