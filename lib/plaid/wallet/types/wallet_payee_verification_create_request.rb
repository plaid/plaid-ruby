# frozen_string_literal: true

module Plaid
  module Wallet
    module Types
      class WalletPayeeVerificationCreateRequest < Internal::Types::Model
        field :idempotency_key, -> { String }, optional: false, nullable: false

        field :wallet_id, -> { String }, optional: false, nullable: false

        field :counterparty, -> { Plaid::Types::WalletPayeeVerificationCreateCounterparty }, optional: false, nullable: false
      end
    end
  end
end
