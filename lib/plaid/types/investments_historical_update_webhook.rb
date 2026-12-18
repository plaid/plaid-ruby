# frozen_string_literal: true

require_relative "../../plaid"

module Plaid
  module Types
    # Fired when an Item's historical investment transaction pull is completed and Plaid has prepared as much historical
    # investment transaction data as possible for the Item. Once this webhook has been fired, the Item's full investment
    # transaction history can be fetched using `/investments/transactions/get`.
    #
    # This webhook will be fired even if no new investment transactions were found. If the historical pull is completed
    # before `/item/public_token/exchange` is called, the webhook will be fired after the token exchange. A `HOLDINGS:
    # DEFAULT_UPDATE` webhook may also be fired if holdings changed.
    #
    # For details on when Plaid pulls investment transaction history asynchronously, see [Investments transactions
    # initialization behavior](https://plaid.com/docs/investments/#investments-transactions-initialization-behavior).
    class InvestmentsHistoricalUpdateWebhook < Internal::Types::Model
      field :webhook_type, -> { String }, optional: false, nullable: false

      field :webhook_code, -> { String }, optional: false, nullable: false

      field :item_id, -> { String }, optional: false, nullable: false

      field :user_id, -> { String }, optional: true, nullable: false

      field :error, -> { Plaid::Types::PlaidError }, optional: true, nullable: true

      field :new_investments_transactions, -> { Float }, optional: false, nullable: false

      field :cancelled_investments_transactions, -> { Float }, optional: false, nullable: false

      field :environment, -> { Plaid::Types::WebhookEnvironmentValues }, optional: false, nullable: false
    end
  end
end
