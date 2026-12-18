# frozen_string_literal: true

require_relative "../../plaid"

module Plaid
  module Types
    # A social media profile the data provider found for the business.
    class BusinessSocialProfile < Internal::Types::Model
      field :platform, -> { Plaid::Types::BusinessSocialPlatform }, optional: false, nullable: false

      field :url, -> { String }, optional: false, nullable: true

      field :username, -> { String }, optional: false, nullable: true

      field :confidence, -> { Plaid::Types::BusinessConfidence }, optional: false, nullable: true
    end
  end
end
