# frozen_string_literal: true

require_relative "../../plaid"

module Plaid
  module Types
    # Error codes to return when Plaid fetches data for a product on this Item, keyed by product. Use this to test
    # product requests that fail after the Item is created. For example, `{"identity": "INSTITUTION_NOT_RESPONDING"}`
    # makes `/identity/get` fail on an Item created with only `transactions`.
    #
    # For a product in `initial_products`, the error makes Item creation fail, except in the case of `transactions`,
    # where the Item is created but its initial update fails. When `force_product_error.transactions` is
    # `ITEM_LOGIN_REQUIRED`, the Item enters the `ITEM_LOGIN_REQUIRED` error state. When
    # `force_product_error.transactions` is any other value, the Item has no error, `/transactions/sync` returns a
    # `transactions_update_status` of `NOT_READY`, `/transactions/get` returns
    # [`PRODUCT_NOT_READY`](https://plaid.com/docs/errors/item/#product_not_ready), and `/transactions/refresh` returns
    # the error in `force_product_error.transactions`.
    class SandboxForceProductError < Internal::Types::Model
      field :transactions, -> { Plaid::Types::SandboxForceProductErrorCode }, optional: true, nullable: false

      field :investments, -> { Plaid::Types::SandboxForceProductErrorCode }, optional: true, nullable: false

      field :liabilities, -> { Plaid::Types::SandboxForceProductErrorCode }, optional: true, nullable: false

      field :identity, -> { Plaid::Types::SandboxForceProductErrorCode }, optional: true, nullable: false

      field :auth, -> { Plaid::Types::SandboxForceProductErrorCode }, optional: true, nullable: false
    end
  end
end
