# frozen_string_literal: true

require_relative "../../plaid"

module Plaid
  module Types
    module SupportAPIIncidentStatus
      extend Plaid::Internal::Types::Enum

      INVESTIGATING = "INVESTIGATING"
      RESOLVING = "RESOLVING"
      MONITORING = "MONITORING"
      RESOLVED = "RESOLVED"
      CLOSED = "CLOSED"
      PAUSED = "PAUSED"
    end
  end
end
