# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class BrandProfileInput < Internal::Types::Model
      field :brand_name, -> { String }, optional: true, nullable: false, api_name: "brandName"

      field :description, -> { String }, optional: true, nullable: false

      field :tagline, -> { String }, optional: true, nullable: false

      field :industry, -> { String }, optional: true, nullable: false

      field :logo_url, -> { String }, optional: true, nullable: false, api_name: "logoUrl"

      field :default_from_name, -> { String }, optional: true, nullable: false, api_name: "defaultFromName"

      field :default_from_email, -> { String }, optional: true, nullable: false, api_name: "defaultFromEmail"

      field :default_reply_to, -> { String }, optional: true, nullable: false, api_name: "defaultReplyTo"

      field :contact_email, -> { String }, optional: true, nullable: false, api_name: "contactEmail"

      field :locale, -> { String }, optional: true, nullable: false

      field :voice_summary, -> { String }, optional: true, nullable: false, api_name: "voiceSummary"

      field :content_dos, -> { String }, optional: true, nullable: false, api_name: "contentDos"

      field :content_donts, -> { String }, optional: true, nullable: false, api_name: "contentDonts"

      field :core_values, -> { Internal::Types::Array[String] }, optional: true, nullable: false, api_name: "coreValues"

      field :personality_traits, -> { Internal::Types::Array[String] }, optional: true, nullable: false, api_name: "personalityTraits"

      field :visual_style_keywords, -> { Internal::Types::Array[String] }, optional: true, nullable: false, api_name: "visualStyleKeywords"

      field :social_links, -> { Internal::Types::Hash[String, String] }, optional: true, nullable: false, api_name: "socialLinks"

      field :writing_style_guidelines, -> { Internal::Types::Hash[String, Object] }, optional: true, nullable: false, api_name: "writingStyleGuidelines"
    end
  end
end
