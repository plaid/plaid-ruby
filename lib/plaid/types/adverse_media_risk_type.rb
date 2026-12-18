# frozen_string_literal: true

require_relative "../../plaid"

module Plaid
  module Types
    module AdverseMediaRiskType
      extend Plaid::Internal::Types::Enum

      TERRORIST_FINANCING = "terrorist_financing"
      MONEY_LAUNDERING = "money_laundering"
      REGULATORY_REPUTATIONAL = "regulatory_reputational"
      FRAUD = "fraud"
    end
  end
end
