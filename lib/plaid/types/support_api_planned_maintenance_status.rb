# frozen_string_literal: true

require_relative "../../plaid"

module Plaid
  module Types
    module SupportAPIPlannedMaintenanceStatus
      extend Plaid::Internal::Types::Enum

      SCHEDULED = "SCHEDULED"
      IN_PROGRESS = "IN_PROGRESS"
      COMPLETED = "COMPLETED"
    end
  end
end
