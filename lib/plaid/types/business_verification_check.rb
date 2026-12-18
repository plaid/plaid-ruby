# frozen_string_literal: true

require_relative "../../plaid"

module Plaid
  module Types
    # Results of matching submitted business information against provider records. `officers` returns a single match
    # summary for all submitted officer names; `registered_agent` matches those names against the business's
    # registered-agent records. Both are `no_input` when officer names were omitted. These name matches do not establish
    # individual identity or beneficial ownership. Returned from creation. Until the check finishes (`status` is
    # `waiting_for_prerequisite` or `active`), and for a sole proprietor, where the check doesn't apply (`status` is
    # `not_applicable`), it has a `null` score, `no_data` match summaries, and `business_details` with `null` values and
    # empty lists. When website analysis or industry classification ran without a business search match, this check has
    # `status: failed` with the same empty results, alongside the website analysis and industry classification results.
    class BusinessVerificationCheck < Internal::Types::Model
      field :status, -> { Plaid::Types::BusinessVerificationStatusBusinessVerificationCheck }, optional: false, nullable: false

      field :score, -> { Integer }, optional: false, nullable: true

      field :name, -> { Plaid::Types::BusinessFieldMatchSummary }, optional: false, nullable: false

      field :address, -> { Plaid::Types::BusinessAddressMatch }, optional: false, nullable: false

      field :tin, -> { Plaid::Types::BusinessTinMatch }, optional: false, nullable: false

      field :officers, -> { Plaid::Types::BusinessFieldMatchSummary }, optional: false, nullable: false

      field :registered_agent, -> { Plaid::Types::BusinessFieldMatchSummary }, optional: false, nullable: false

      field :business_details, -> { Plaid::Types::BusinessDetails }, optional: false, nullable: false
    end
  end
end
