# frozen_string_literal: true

module Plaid
  module BusinessVerification
    class Client
      # @param client [Plaid::Internal::Http::RawClient]
      #
      # @return [void]
      def initialize(client:)
        @client = client
      end

      # Retrieve the current status and results of a business verification. After receiving a `BUSINESS_VERIFICATION`
      # webhook with `webhook_code: STATUS_UPDATED`, pass the payload's `business_verification_id` and call this
      # endpoint in the Plaid environment specified in the payload.
      #
      # If you haven't received a webhook with a final status, poll this endpoint in the same environment as
      # `/business_verification/create`, using the `id` from that response as `business_verification_id`. Stop polling
      # when the top-level `status` is `success` or `failed`. A verification in `pending_review` stays there until your
      # team reviews its screening hits in the Plaid Dashboard, so it can remain in that state much longer than
      # automated checks take.
      #
      # Result objects can be `null` while checks are processing or when no result is available. Read the overall
      # `status` and individual check results to determine the outcome.
      #
      # @param request_options [Hash]
      # @param params [Plaid::BusinessVerification::Types::BusinessVerificationGetRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @example
      #   client.business_verification.get(business_verification_id: "busver_52xR9LKo77r1Np")
      #
      # @return [Plaid::Types::BusinessVerificationGetResponse]
      def get(request_options: {}, **params)
        params = Plaid::Internal::Types::Utils.normalize_keys(params)
        request = Plaid::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "business_verification/get",
          body: Plaid::BusinessVerification::Types::BusinessVerificationGetRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Plaid::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          begin
            (response.body.to_s.empty? ? nil : Plaid::Types::BusinessVerificationGetResponse.load(response.body))
          rescue ::JSON::ParserError
            raise Plaid::Errors::ResponseError.new(response.body, code: code, headers: response.to_hash)
          end
        else
          error_class = Plaid::Errors::ResponseError.subclass_for_code(code)
          error_types = {
            400 => Plaid::Types::PlaidError,
            401 => Plaid::Types::PlaidError,
            429 => Plaid::Types::PlaidError,
            500 => Plaid::Types::PlaidError,
            (400..499) => Plaid::Types::PlaidError,
            (500..599) => Plaid::Types::PlaidError
          }
          error_body = Plaid::Errors::ResponseError.load_error_body(code, response.body, error_types)
          raise error_class.new(response.body, code: code, body: error_body, headers: response.to_hash)
        end
      end

      # Create a business verification to check a business's identity and risk profile. Provide a published
      # `template_id`, `client_user_id`, business name, and complete US business address. Plaid applies the active
      # published version of the template in the requested environment. The template configures the checks, including
      # optional website analysis and industry classification. The response identifies the applied template and version
      # and includes `requested_checks` for the selected optional checks.
      #
      # Verification processing is asynchronous. A newly created verification initially has `status: active`. Save the
      # returned `id` to look up the verification. If you subscribe to the Business Verification status event, Plaid
      # sends a `BUSINESS_VERIFICATION` webhook with `webhook_code: STATUS_UPDATED` whenever the verification's status
      # changes, including when it moves to `pending_review` and when it reaches `success` or `failed`. Call
      # `/business_verification/get` to retrieve the current status and results.
      #
      # A duplicate create for the same client, `client_user_id`, and logical `template_id` returns HTTP 400 by default,
      # regardless of template version. Set `is_idempotent` to `true` to return the existing verification and its
      # originally applied template version. Schema-valid input differences are ignored; inputs are not updated and
      # checks are not rerun. If the existing verification was started through a hosted Business Verification flow and
      # hasn't been submitted yet, the request returns HTTP 400 even when `is_idempotent` is `true`.
      #
      # @param request_options [Hash]
      # @param params [Plaid::BusinessVerification::Types::BusinessVerificationCreateRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @example
      #   client.business_verification.create(
      #     template_id: "busvtmp_4FrXJvfQU3zGUR",
      #     client_user_id: "your-db-id-3b24110",
      #     business: {
      #       name: "Acme Corporation",
      #       address: {
      #         street: "123 Main St.",
      #         city: "Pawnee",
      #         country: "US"
      #       }
      #     }
      #   )
      #
      # @return [Plaid::Types::BusinessVerificationCreateResponse]
      def create(request_options: {}, **params)
        params = Plaid::Internal::Types::Utils.normalize_keys(params)
        request = Plaid::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "business_verification/create",
          body: Plaid::BusinessVerification::Types::BusinessVerificationCreateRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Plaid::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          begin
            (response.body.to_s.empty? ? nil : Plaid::Types::BusinessVerificationCreateResponse.load(response.body))
          rescue ::JSON::ParserError
            raise Plaid::Errors::ResponseError.new(response.body, code: code, headers: response.to_hash)
          end
        else
          error_class = Plaid::Errors::ResponseError.subclass_for_code(code)
          error_types = {
            400 => Plaid::Types::PlaidError,
            401 => Plaid::Types::PlaidError,
            429 => Plaid::Types::PlaidError,
            500 => Plaid::Types::PlaidError,
            (400..499) => Plaid::Types::PlaidError,
            (500..599) => Plaid::Types::PlaidError
          }
          error_body = Plaid::Errors::ResponseError.load_error_body(code, response.body, error_types)
          raise error_class.new(response.body, code: code, body: error_body, headers: response.to_hash)
        end
      end
    end
  end
end
