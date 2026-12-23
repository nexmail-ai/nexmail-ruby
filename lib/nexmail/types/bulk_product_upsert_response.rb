# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class BulkProductUpsertResponse < Internal::Types::Model
      field :upserted, -> { Float }, optional: false, nullable: false

      field :failed, -> { Float }, optional: false, nullable: false

      field :results, -> { Internal::Types::Array[Nexmail::Types::BulkProductResult] }, optional: false, nullable: false
    end
  end
end
