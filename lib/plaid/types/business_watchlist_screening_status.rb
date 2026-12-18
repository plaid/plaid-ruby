# frozen_string_literal: true

require_relative "../../plaid"

module Plaid
  module Types
    module BusinessWatchlistScreeningStatus
      extend Plaid::Internal::Types::Enum

      WAITING_FOR_PREREQUISITE = "waiting_for_prerequisite"
      ACTIVE = "active"
      PENDING_REVIEW = "pending_review"
      SUCCESS = "success"
      FAILED = "failed"
      NOT_APPLICABLE = "not_applicable"
      MANUALLY_APPROVED = "manually_approved"
      MANUALLY_REJECTED = "manually_rejected"
    end
  end
end
