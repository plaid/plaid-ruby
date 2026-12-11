# frozen_string_literal: true

require_relative "../../plaid"

module Plaid
  module Types
    # Information about the device being used to initiate the authorization. Plaid sends these fields to its risk
    # evaluation for the authorization, including guarantee decisions.
    class TransferAuthorizationDevice < Internal::Types::Model
      field :ip_address, -> { String }, optional: true, nullable: false

      field :user_agent, -> { String }, optional: true, nullable: false
    end
  end
end
