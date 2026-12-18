# frozen_string_literal: true

require_relative "../../plaid"

module Plaid
  module Types
    # A news article that mentions the person or business matched by an adverse media hit.
    class AdverseMediaArticle < Internal::Types::Model
      field :url, -> { String }, optional: false, nullable: false

      field :title, -> { String }, optional: false, nullable: true

      field :published_at, -> { String }, optional: false, nullable: true

      field :snippets, -> { Internal::Types::Array[String] }, optional: false, nullable: false
    end
  end
end
