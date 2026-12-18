# frozen_string_literal: true

require_relative "../../plaid"

module Plaid
  module Types
    # Whether the website's SSL certificate is reported as valid and active. `is_valid` uses `yes` for true, `no` for
    # false, and `no_data` when a result is unavailable. SSL validity does not establish the business's legitimacy.
    class BusinessWebsiteSsl < Internal::Types::Model
      field :is_valid, -> { Plaid::Types::BusinessCheckBooleanStatus }, optional: false, nullable: false
    end
  end
end
