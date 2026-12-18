# frozen_string_literal: true

require_relative "../../plaid"

module Plaid
  module Types
    # Domain registration information for the business website. `domain_created_at` is when the domain was first
    # registered, `domain_updated_at` is when the registration record was last updated, and `domain_expires_at` is its
    # expiration date. These dates describe the domain's history.
    class BusinessWhoisRecord < Internal::Types::Model
      field :domain_created_at, -> { String }, optional: false, nullable: true

      field :domain_updated_at, -> { String }, optional: false, nullable: true

      field :domain_expires_at, -> { String }, optional: false, nullable: true

      field :registrar, -> { String }, optional: false, nullable: true
    end
  end
end
