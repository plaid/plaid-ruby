# frozen_string_literal: true

require_relative "../../plaid"

module Plaid
  module Types
    # Data returned from the financial institution about the owner or owners of an account. `names` is non-empty, except
    # in Base Reports. Any of the lists can be `null` instead of empty in some responses, such as Base Reports and
    # manually entered identities on `/processor/identity/get`.
    class Owner < Internal::Types::Model
      field :names, -> { Internal::Types::Array[String] }, optional: false, nullable: true

      field :phone_numbers, -> { Internal::Types::Array[Plaid::Types::PhoneNumber] }, optional: false, nullable: true

      field :emails, -> { Internal::Types::Array[Plaid::Types::Email] }, optional: false, nullable: true

      field :addresses, -> { Internal::Types::Array[Plaid::Types::Address] }, optional: false, nullable: true

      field :document_id, -> { String }, optional: true, nullable: true
    end
  end
end
