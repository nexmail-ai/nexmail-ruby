# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class BrandSummary < Internal::Types::Model
      field :id, -> { String }, optional: false, nullable: false

      field :name, -> { String }, optional: false, nullable: false

      field :website, -> { String }, optional: true, nullable: true

      field :extraction_status, -> { Nexmail::Types::BrandSummaryExtractionStatus }, optional: false, nullable: false, api_name: "extractionStatus"
    end
  end
end
