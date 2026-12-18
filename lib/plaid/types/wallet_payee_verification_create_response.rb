# frozen_string_literal: true

require_relative "../../plaid"

module Plaid
  module Types
    # WalletPayeeVerificationCreateResponse defines the response schema for `/wallet/payee/verification/create`
    class WalletPayeeVerificationCreateResponse < Internal::Types::Model
      field :payee_verification_id, -> { String }, optional: false, nullable: false

      field :wallet_id, -> { String }, optional: false, nullable: false

      field :verification_scheme, -> { Plaid::Types::WalletPayeeVerificationScheme }, optional: false, nullable: false

      field :status, -> { Plaid::Types::WalletPayeeVerificationStatus }, optional: false, nullable: false

      field :result_code, -> { Plaid::Types::WalletPayeeVerificationResultCode }, optional: false, nullable: true

      field :matched_name, -> { String }, optional: false, nullable: true

      field :matched_holder_category, -> { Plaid::Types::WalletPayeeVerificationMatchedHolderCategory }, optional: false, nullable: true

      field :created_at, -> { String }, optional: false, nullable: false

      field :request_id, -> { String }, optional: false, nullable: false
    end
  end
end
