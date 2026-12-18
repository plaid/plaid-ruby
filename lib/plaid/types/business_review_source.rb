# frozen_string_literal: true

require_relative "../../plaid"

module Plaid
  module Types
    module BusinessReviewSource
      extend Plaid::Internal::Types::Enum

      YELP = "yelp"
      GOOGLE = "google"
      TRUSTPILOT = "trustpilot"
      TRIPADVISOR = "tripadvisor"
      OTHER = "other"
    end
  end
end
