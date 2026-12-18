# frozen_string_literal: true

require_relative "../../plaid"

module Plaid
  module Types
    module SupportAPIIncidentAttribution
      extend Plaid::Internal::Types::Enum

      DATA_PARTNER = "DATA_PARTNER"
      PLAID = "PLAID"
    end
  end
end
