# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class OnsiteSubscribe < Internal::Types::Model
      field :k, -> { String }, optional: true, nullable: false

      field :list_id, -> { String }, optional: false, nullable: false, api_name: "listId"

      field :email, -> { String }, optional: false, nullable: false

      field :phone, -> { String }, optional: true, nullable: false

      field :first_name, -> { String }, optional: true, nullable: false, api_name: "firstName"

      field :last_name, -> { String }, optional: true, nullable: false, api_name: "lastName"

      field :properties, -> { Internal::Types::Hash[String, Object] }, optional: true, nullable: false

      field :anonymous_id, -> { String }, optional: true, nullable: false, api_name: "anonymousId"

      field :page_url, -> { String }, optional: true, nullable: false, api_name: "pageUrl"

      field :consent_text, -> { String }, optional: true, nullable: false, api_name: "consentText"

      field :hp, -> { String }, optional: true, nullable: false

      field :turnstile_token, -> { String }, optional: true, nullable: false, api_name: "turnstileToken"

      field :cf_turnstile_response, -> { String }, optional: true, nullable: false, api_name: "cf-turnstile-response"
    end
  end
end
