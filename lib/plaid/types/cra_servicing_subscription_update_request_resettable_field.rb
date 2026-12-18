# frozen_string_literal: true

require_relative "../../plaid"

module Plaid
  module Types
    module CraServicingSubscriptionUpdateRequestResettableField
      extend Plaid::Internal::Types::Enum

      WEBHOOK = "webhook"
      DAYS_REQUESTED = "days_requested"
    end
  end
end
