# frozen_string_literal: true

require_relative "../../plaid"

module Plaid
  module Types
    # Requests the given version of the Home Lending Insights product. Home Lending Insights accepts no additional
    # configuration today.
    class CraReportCreateHomeLendingInsightsProductConfig < Internal::Types::Model
      field :version, -> { String }, optional: false, nullable: false
    end
  end
end
