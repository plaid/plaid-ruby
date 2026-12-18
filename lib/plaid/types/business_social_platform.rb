# frozen_string_literal: true

require_relative "../../plaid"

module Plaid
  module Types
    module BusinessSocialPlatform
      extend Plaid::Internal::Types::Enum

      LINKEDIN_PERSONAL = "linkedin_personal"
      LINKEDIN_COMPANY = "linkedin_company"
      INSTAGRAM = "instagram"
      FACEBOOK = "facebook"
      YOUTUBE = "youtube"
      TIKTOK = "tiktok"
      PINTEREST = "pinterest"
      X = "x"
    end
  end
end
