# frozen_string_literal: true

require_relative "../../plaid"

module Plaid
  module Types
    # Results from the business risk assessment check. Returned from creation. `score` is `null` until the check
    # finishes (`status` is `waiting_for_prerequisite` or `active`), and for a sole proprietor, where the check doesn't
    # apply (`status` is `not_applicable`). Missing risk evidence isn't treated as a failure, so when neither the
    # business search nor website analysis returned risk evidence, `status` is `success` and `score` is `null`.
    class BusinessRiskCheck < Internal::Types::Model
      field :status, -> { Plaid::Types::BusinessVerificationStatusRiskCheck }, optional: false, nullable: false

      field :score, -> { Integer }, optional: false, nullable: true
    end
  end
end
