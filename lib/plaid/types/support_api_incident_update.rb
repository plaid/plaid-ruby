# frozen_string_literal: true

require_relative "../../plaid"

module Plaid
  module Types
    # A public update in the incident timeline.
    class SupportAPIIncidentUpdate < Internal::Types::Model
      field :update_time, -> { String }, optional: false, nullable: false

      field :description, -> { String }, optional: false, nullable: false

      field :status, -> { Plaid::Types::SupportAPIIncidentStatus }, optional: false, nullable: false
    end
  end
end
