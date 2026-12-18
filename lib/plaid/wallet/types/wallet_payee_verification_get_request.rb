# frozen_string_literal: true

module Plaid
  module Wallet
    module Types
      class WalletPayeeVerificationGetRequest < Internal::Types::Model
        field :payee_verification_id, -> { String }, optional: false, nullable: false
      end
    end
  end
end
