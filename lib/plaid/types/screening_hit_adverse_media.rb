# frozen_string_literal: true

require_relative "../../plaid"

module Plaid
  module Types
    # The risk types and news coverage behind an adverse media hit. Present only on hits whose `list_code` is
    # `ADVERSE_MEDIA`. Unlike other hits, an adverse media hit's risk types and articles can change after it is
    # confirmed or dismissed, as the news coverage behind it changes. When a reviewed hit gains an article, it goes back
    # to `pending_review`, and its screening returns to `pending_review` unless the screening was rejected.
    class ScreeningHitAdverseMedia < Internal::Types::Model
      field :risk_types, -> { Internal::Types::Array[Plaid::Types::AdverseMediaRiskType] }, optional: false, nullable: false

      field :articles, -> { Internal::Types::Array[Plaid::Types::AdverseMediaArticle] }, optional: false, nullable: false

      field :article_count, -> { Integer }, optional: false, nullable: false
    end
  end
end
