# frozen_string_literal: true

require_relative "../../plaid"

module Plaid
  module Types
    # The resource ID and applied version number of the template configuring this Business Verification. Publishing a
    # newer version does not change this reference.
    class BusinessVerificationTemplateReference < Internal::Types::Model
      field :id, -> { String }, optional: false, nullable: false

      field :version, -> { Integer }, optional: false, nullable: false
    end
  end
end
