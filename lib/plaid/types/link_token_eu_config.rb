# frozen_string_literal: true

require_relative "../../plaid"

module Plaid
  module Types
    # Deprecated. Configured Modular Link, which is no longer supported.
    class LinkTokenEuConfig < Internal::Types::Model
      field :headless, -> { Internal::Types::Boolean }, optional: true, nullable: false
    end
  end
end
