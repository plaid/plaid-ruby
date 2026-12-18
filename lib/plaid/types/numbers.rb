# frozen_string_literal: true

require_relative "../../plaid"

module Plaid
  module Types
    # Account and bank identifier number data used to configure the test account. All values are optional. Sandbox uses
    # these numbers on `depository` accounts with a subtype of `checking`, `savings`, `cash management`, or `limited
    # purpose checking`, and on `investment` accounts with the `brokerage` subtype. When `numbers` is missing or
    # incomplete, such as an `international_iban` without `international_bic`, Sandbox gives those depository accounts
    # US ACH numbers regardless of their `currency`. Brokerage accounts get ACATS numbers, plus ACH numbers at
    # institutions that support Auth for brokerage accounts.
    class Numbers < Internal::Types::Model
      field :account, -> { String }, optional: true, nullable: false

      field :ach_routing, -> { String }, optional: true, nullable: false

      field :ach_wire_routing, -> { String }, optional: true, nullable: false

      field :eft_institution, -> { String }, optional: true, nullable: false

      field :eft_branch, -> { String }, optional: true, nullable: false

      field :international_bic, -> { String }, optional: true, nullable: false

      field :international_iban, -> { String }, optional: true, nullable: false

      field :bacs_sort_code, -> { String }, optional: true, nullable: false

      field :acats_dtc_number, -> { String }, optional: true, nullable: false
    end
  end
end
