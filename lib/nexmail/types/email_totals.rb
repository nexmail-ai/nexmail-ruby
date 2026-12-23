# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class EmailTotals < Internal::Types::Model
      field :total, -> { Float }, optional: false, nullable: false

      field :queued, -> { Float }, optional: false, nullable: false

      field :sent, -> { Float }, optional: false, nullable: false

      field :opened, -> { Float }, optional: false, nullable: false

      field :failed, -> { Float }, optional: false, nullable: false

      field :errors, -> { Internal::Types::Hash[String, Integer] }, optional: false, nullable: false

      field :delivered, -> { Float }, optional: false, nullable: false

      field :clicked, -> { Float }, optional: false, nullable: false

      field :bounced, -> { Float }, optional: false, nullable: false

      field :complained, -> { Float }, optional: false, nullable: false
    end
  end
end
