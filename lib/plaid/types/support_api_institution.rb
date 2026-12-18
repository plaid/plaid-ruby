# frozen_string_literal: true

require_relative "../../plaid"

module Plaid
  module Types
    # An institution affected by an incident or planned maintenance.
    class SupportAPIInstitution < Internal::Types::Model
      field :institution_id, -> { String }, optional: false, nullable: false

      field :name, -> { String }, optional: false, nullable: false
    end
  end
end
