# frozen_string_literal: true

require_relative "../../plaid"

module Plaid
  module Types
    module BusinessVerificationWarningCode
      extend Plaid::Internal::Types::Enum

      TIN_VERIFICATION_UNAVAILABLE = "TIN_VERIFICATION_UNAVAILABLE"
    end
  end
end
