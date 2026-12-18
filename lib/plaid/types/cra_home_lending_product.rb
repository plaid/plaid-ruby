# frozen_string_literal: true

require_relative "../../plaid"

module Plaid
  module Types
    # Deprecated. Identifies a version of Home Lending Insights by its legacy product name. Use
    # `cra_home_lending_insights`.
    class CraHomeLendingProduct < Internal::Types::Model
      field :version, -> { String }, optional: false, nullable: false
    end
  end
end
