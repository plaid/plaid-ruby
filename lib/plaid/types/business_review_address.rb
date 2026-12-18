# frozen_string_literal: true

require_relative "../../plaid"

module Plaid
  module Types
    # The address on the listing. `null` when the listing has no address.
    class BusinessReviewAddress < Internal::Types::Model
      field :full, -> { String }, optional: false, nullable: false
    end
  end
end
