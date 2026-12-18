# frozen_string_literal: true

require_relative "../../plaid"

module Plaid
  module Types
    module SandboxForceProductErrorCode
      extend Plaid::Internal::Types::Enum

      ACCESS_NOT_GRANTED = "ACCESS_NOT_GRANTED"
      INSTITUTION_NOT_RESPONDING = "INSTITUTION_NOT_RESPONDING"
      INTERNAL_SERVER_ERROR = "INTERNAL_SERVER_ERROR"
      ITEM_LOGIN_REQUIRED = "ITEM_LOGIN_REQUIRED"
    end
  end
end
