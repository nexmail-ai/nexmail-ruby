# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class BulkProductResult < Internal::Types::Model
      field :external_id, -> { String }, optional: false, nullable: false, api_name: "externalId"

      field :status, -> { Nexmail::Types::BulkProductResultStatus }, optional: false, nullable: false

      field :id, -> { String }, optional: true, nullable: true

      field :error, -> { String }, optional: true, nullable: true
    end
  end
end
