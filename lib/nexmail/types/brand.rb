# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class Brand < Internal::Types::Model
      field :id, -> { String }, optional: false, nullable: false

      field :name, -> { String }, optional: false, nullable: false

      field :website, -> { String }, optional: true, nullable: true

      field :description, -> { String }, optional: true, nullable: true

      field :tagline, -> { String }, optional: true, nullable: true

      field :industry, -> { String }, optional: true, nullable: true

      field :logo_url, -> { String }, optional: true, nullable: true, api_name: "logoUrl"

      field :locale, -> { String }, optional: true, nullable: true

      field :voice_summary, -> { String }, optional: true, nullable: true, api_name: "voiceSummary"

      field :content_dos, -> { String }, optional: true, nullable: true, api_name: "contentDos"

      field :content_donts, -> { String }, optional: true, nullable: true, api_name: "contentDonts"

      field :currency_code, -> { String }, optional: false, nullable: false, api_name: "currencyCode"

      field :default_from_name, -> { String }, optional: true, nullable: true, api_name: "defaultFromName"

      field :default_from_email, -> { String }, optional: true, nullable: true, api_name: "defaultFromEmail"

      field :default_reply_to, -> { String }, optional: true, nullable: true, api_name: "defaultReplyTo"

      field :core_values, -> { Internal::Types::Array[String] }, optional: true, nullable: false, api_name: "coreValues"

      field :personality_traits, -> { Internal::Types::Array[String] }, optional: true, nullable: false, api_name: "personalityTraits"

      field :visual_style_keywords, -> { Internal::Types::Array[String] }, optional: true, nullable: false, api_name: "visualStyleKeywords"

      field :social_links, -> { Internal::Types::Hash[String, String] }, optional: true, nullable: true, api_name: "socialLinks"

      field :writing_style_guidelines, -> { Internal::Types::Hash[String, Object] }, optional: true, nullable: true, api_name: "writingStyleGuidelines"

      field :colors, -> { Internal::Types::Array[Nexmail::Types::BrandColor] }, optional: false, nullable: false

      field :fonts, -> { Internal::Types::Array[Nexmail::Types::BrandFont] }, optional: false, nullable: false

      field :nav_links, -> { Internal::Types::Array[Nexmail::Types::BrandNavLink] }, optional: false, nullable: false, api_name: "navLinks"

      field :extraction_status, -> { Nexmail::Types::BrandExtractionStatus }, optional: false, nullable: false, api_name: "extractionStatus"

      field :extracted_at, -> { String }, optional: true, nullable: true, api_name: "extractedAt"
    end
  end
end
