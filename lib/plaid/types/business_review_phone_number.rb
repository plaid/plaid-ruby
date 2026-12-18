# frozen_string_literal: true

require_relative "../../plaid"

module Plaid
  module Types
    # The phone number on the listing. `null` when the listing has no valid phone number.
    class BusinessReviewPhoneNumber < Internal::Types::Model
      field :number, -> { String }, optional: false, nullable: false
    end
  end
end
