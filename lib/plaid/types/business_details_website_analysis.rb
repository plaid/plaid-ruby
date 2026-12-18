# frozen_string_literal: true

require_relative "../../plaid"

module Plaid
  module Types
    # Results of website analysis: how well the business's online presence matched the submitted business information,
    # what the analysis found about the submitted website, and the social media profiles and review site listings the
    # data provider found for the business. `null` when the verification did not include website analysis, or when no
    # website analysis result is available.
    #
    # `is_parked` indicates whether the domain is undeveloped or displays a parked page. `email_is_deliverable`
    # indicates whether email for the analyzed domain is reported as deliverable; it does not verify control of an
    # individual mailbox. These fields and `ssl.is_valid` use `yes` for true, `no` for false, and `no_data` when a
    # result is unavailable, including when no website was analyzed.
    class BusinessDetailsWebsiteAnalysis < Internal::Types::Model
      field :score, -> { Integer }, optional: false, nullable: true

      field :address, -> { Plaid::Types::BusinessFieldMatchSummary }, optional: false, nullable: false

      field :phone_number, -> { Plaid::Types::BusinessFieldMatchSummary }, optional: false, nullable: false

      field :email_address, -> { Plaid::Types::BusinessFieldMatchSummary }, optional: false, nullable: false

      field :website, -> { Plaid::Types::BusinessFieldMatchSummary }, optional: false, nullable: false

      field :is_parked, -> { Plaid::Types::BusinessCheckBooleanStatus }, optional: false, nullable: false

      field :email_is_deliverable, -> { Plaid::Types::BusinessCheckBooleanStatus }, optional: false, nullable: false

      field :website_build_status, -> { Plaid::Types::BusinessWebsiteBuildStatus }, optional: false, nullable: true

      field :whois_record, -> { Plaid::Types::BusinessWhoisRecord }, optional: false, nullable: false

      field :ssl, -> { Plaid::Types::BusinessWebsiteSsl }, optional: false, nullable: false

      field :social_profiles, -> { Internal::Types::Array[Plaid::Types::BusinessSocialProfile] }, optional: false, nullable: false

      field :reviews, -> { Internal::Types::Array[Plaid::Types::BusinessReview] }, optional: false, nullable: false
    end
  end
end
