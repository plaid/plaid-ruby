# frozen_string_literal: true

module Plaid
  module Issues
    module Types
      class BetaIncidentsV1GetRequest < Internal::Types::Model
        field :incident_id, -> { String }, optional: false, nullable: false
      end
    end
  end
end
