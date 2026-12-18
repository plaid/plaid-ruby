# frozen_string_literal: true

require_relative "../../plaid"

module Plaid
  module Types
    # A planned maintenance window at one or more institutions.
    class SupportAPIPlannedMaintenance < Internal::Types::Model
      field :institutions, -> { Internal::Types::Array[Plaid::Types::SupportAPIInstitution] }, optional: false, nullable: false

      field :attribution, -> { Plaid::Types::SupportAPIPlannedMaintenanceAttribution }, optional: false, nullable: false

      field :status, -> { Plaid::Types::SupportAPIPlannedMaintenanceStatus }, optional: false, nullable: false

      field :start_time, -> { String }, optional: false, nullable: false

      field :end_time, -> { String }, optional: false, nullable: false

      field :is_recurring, -> { Internal::Types::Boolean }, optional: false, nullable: false

      field :behaviors, -> { Internal::Types::Array[Plaid::Types::SupportAPIPlannedMaintenanceBehavior] }, optional: false, nullable: false
    end
  end
end
