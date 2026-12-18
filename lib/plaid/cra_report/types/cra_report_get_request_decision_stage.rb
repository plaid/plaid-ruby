# frozen_string_literal: true

require_relative "../../../plaid"

module Plaid
  module CraReport
    module Types
      module CraReportGetRequestDecisionStage
        extend Plaid::Internal::Types::Enum

        PREQUALIFICATION = "PREQUALIFICATION"
        DECISIONING = "DECISIONING"
        SERVICING = "SERVICING"
      end
    end
  end
end
