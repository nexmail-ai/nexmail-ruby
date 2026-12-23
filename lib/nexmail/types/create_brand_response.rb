# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    class CreateBrandResponse < Internal::Types::Model
      field :data, -> { Nexmail::Types::Brand }, optional: false, nullable: false

      field :plan, -> { Nexmail::Types::BrandPlan }, optional: false, nullable: false

      field :white_glove_trial_engagement_id, -> { String }, optional: true, nullable: true, api_name: "whiteGloveTrialEngagementId"
    end
  end
end
