# frozen_string_literal: true

module Nexmail
  module Brands
    module Types
      class CreateBrand < Internal::Types::Model
        field :name, -> { String }, optional: false, nullable: false

        field :plan, -> { Nexmail::Types::BrandPlan }, optional: false, nullable: false

        field :trial_brief, -> { String }, optional: true, nullable: false, api_name: "trialBrief"

        field :website_url, -> { String }, optional: true, nullable: false, api_name: "websiteUrl"

        field :scrape_website, -> { Internal::Types::Boolean }, optional: true, nullable: false, api_name: "scrapeWebsite"

        field :profile, -> { Nexmail::Types::BrandProfileInput }, optional: true, nullable: false
      end
    end
  end
end
