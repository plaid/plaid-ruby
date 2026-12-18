# frozen_string_literal: true

require_relative "../../plaid"

module Plaid
  module Types
    # The payee to check. `holder_category` is required when `numbers.bacs` is set.
    class WalletPayeeVerificationCreateCounterparty < Internal::Types::Model
      field :name, -> { String }, optional: false, nullable: false

      field :holder_category, -> { Plaid::Types::WalletTransactionCounterpartyHolderCategory }, optional: true, nullable: false

      field :numbers, -> { Plaid::Types::WalletTransactionCounterpartyNumbers }, optional: false, nullable: false
    end
  end
end
