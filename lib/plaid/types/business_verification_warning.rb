# frozen_string_literal: true

require_relative "../../plaid"

module Plaid
  module Types
    # A warning about unavailable or incomplete verification data.
    class BusinessVerificationWarning < Internal::Types::Model
      field :warning_code, -> { Plaid::Types::BusinessVerificationWarningCode }, optional: false, nullable: false
    end
  end
end
