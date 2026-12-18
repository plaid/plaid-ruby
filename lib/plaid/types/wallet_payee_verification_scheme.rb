# frozen_string_literal: true

require_relative "../../plaid"

module Plaid
  module Types
    module WalletPayeeVerificationScheme
      extend Plaid::Internal::Types::Enum

      COP = "COP"
      VOP = "VOP"
    end
  end
end
