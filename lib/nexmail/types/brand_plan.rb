# frozen_string_literal: true

require_relative "../../nexmail"

module Nexmail
  module Types
    module BrandPlan
      extend Nexmail::Internal::Types::Enum

      WHITE_GLOVE_TRIAL = "white_glove_trial"
      WHITE_GLOVE = "white_glove"
      FIGMA_ONLY = "figma_only"
    end
  end
end
