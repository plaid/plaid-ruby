# frozen_string_literal: true

require_relative "../../plaid"

module Plaid
  module Types
    # A customer-facing announcement about an institution. Announcement content and visibility are shared across all
    # clients.
    class SupportAPIAnnouncement < Internal::Types::Model
      field :announcement_id, -> { String }, optional: false, nullable: false

      field :institution_id, -> { String }, optional: false, nullable: false

      field :institution_name, -> { String }, optional: false, nullable: false

      field :title, -> { String }, optional: false, nullable: false

      field :description, -> { String }, optional: false, nullable: false

      field :start_time, -> { String }, optional: false, nullable: false

      field :end_time, -> { String }, optional: false, nullable: true
    end
  end
end
