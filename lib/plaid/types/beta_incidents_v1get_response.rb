# frozen_string_literal: true

require_relative "../../plaid"

module Plaid
  module Types
    # BetaIncidentsV1GetResponse defines the response schema for `/beta/incidents/v1/get`.
    class BetaIncidentsV1GetResponse < Internal::Types::Model
      field :incident, -> { Plaid::Types::SupportAPIIncident }, optional: false, nullable: false

      field :request_id, -> { String }, optional: false, nullable: false
    end
  end
end
