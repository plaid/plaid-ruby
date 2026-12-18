# frozen_string_literal: true

require_relative "../../plaid"

module Plaid
  module Types
    # Results from the initial entity watchlist screening for this business verification. When watchlist screening isn't
    # configured on the template, the object is still returned, with a `status` of `not_applicable`.
    class BusinessWatchlistScreeningCheck < Internal::Types::Model
      field :status, -> { Plaid::Types::BusinessWatchlistScreeningStatus }, optional: false, nullable: false

      field :entity_watchlist_screening_id, -> { String }, optional: false, nullable: true
    end
  end
end
