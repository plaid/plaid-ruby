# frozen_string_literal: true

require_relative "../../plaid"

module Plaid
  module Types
    module SupportAPIIncidentType
      extend Plaid::Internal::Types::Enum

      CONNECTION_ERROR = "CONNECTION_ERROR"
      DATA_QUALITY = "DATA_QUALITY"
    end
  end
end
