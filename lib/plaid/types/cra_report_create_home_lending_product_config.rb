# frozen_string_literal: true

require_relative "../../plaid"

module Plaid
  module Types
    # Deprecated. Requests a version of Home Lending Insights by its legacy product name. Use
    # `cra_home_lending_insights`. Home Lending Insights accepts no additional configuration.
    class CraReportCreateHomeLendingProductConfig < Internal::Types::Model
      field :version, -> { String }, optional: false, nullable: false
    end
  end
end
