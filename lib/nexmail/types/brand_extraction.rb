# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class BrandExtraction < Internal::Types::Model
      field :status, -> { Nexmail::Types::BrandExtractionStatus }, optional: false, nullable: false

      field :extracted_at, -> { String }, optional: true, nullable: true, api_name: "extractedAt"

      field :source_url, -> { String }, optional: true, nullable: true, api_name: "sourceUrl"
    end
  end
end
