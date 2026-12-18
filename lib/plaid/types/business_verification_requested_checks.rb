# frozen_string_literal: true

require_relative "../../plaid"

module Plaid
  module Types
    # The optional checks selected by the template applied to this business verification. Use these values with the
    # verification and check statuses to interpret result availability.
    class BusinessVerificationRequestedChecks < Internal::Types::Model
      field :include_website_analysis, -> { Internal::Types::Boolean }, optional: false, nullable: false

      field :include_industry_classification, -> { Internal::Types::Boolean }, optional: false, nullable: false
    end
  end
end
