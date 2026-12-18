# frozen_string_literal: true

require_relative "../../plaid"

module Plaid
  module Types
    # A listing for the business on a review site, as the data provider found it.
    class BusinessReview < Internal::Types::Model
      field :source, -> { Plaid::Types::BusinessReviewSource }, optional: false, nullable: false

      field :url, -> { String }, optional: false, nullable: true

      field :confidence, -> { Plaid::Types::BusinessConfidence }, optional: false, nullable: true

      field :rating, -> { Float }, optional: false, nullable: true

      field :review_count, -> { Integer }, optional: false, nullable: true

      field :summary, -> { String }, optional: false, nullable: true

      field :listed_phone_number, -> { Plaid::Types::BusinessReviewPhoneNumber }, optional: false, nullable: true

      field :listed_address, -> { Plaid::Types::BusinessReviewAddress }, optional: false, nullable: true

      field :listed_website, -> { String }, optional: false, nullable: true
    end
  end
end
