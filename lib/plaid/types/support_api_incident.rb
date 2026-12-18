# frozen_string_literal: true

require_relative "../../plaid"

module Plaid
  module Types
    # A customer-visible institution incident. Incident content and visibility are shared across all clients.
    class SupportAPIIncident < Internal::Types::Model
      field :incident_id, -> { String }, optional: false, nullable: false

      field :incident_type, -> { Plaid::Types::SupportAPIIncidentType }, optional: false, nullable: false

      field :institutions, -> { Internal::Types::Array[Plaid::Types::SupportAPIInstitution] }, optional: false, nullable: false

      field :attribution, -> { Plaid::Types::SupportAPIIncidentAttribution }, optional: false, nullable: false

      field :status, -> { Plaid::Types::SupportAPIIncidentStatus }, optional: false, nullable: false

      field :title, -> { String }, optional: false, nullable: false

      field :behaviors, -> { Internal::Types::Array[Plaid::Types::SupportAPIIncidentBehavior] }, optional: false, nullable: false

      field :updates, -> { Internal::Types::Array[Plaid::Types::SupportAPIIncidentUpdate] }, optional: false, nullable: false

      field :open_time, -> { String }, optional: false, nullable: false

      field :close_time, -> { String }, optional: false, nullable: true

      field :impact_start_time, -> { String }, optional: false, nullable: false

      field :impact_end_time, -> { String }, optional: false, nullable: true
    end
  end
end
