# frozen_string_literal: true

module Nordlet
  module Calendar
    class Client
      # @param client [Nordlet::Internal::Http::RawClient]
      #
      # @return [void]
      def initialize(client:)
        @client = client
      end

      # Lists, in due-date order, the filing deadlines Nordlet derives for the company from its country and profile
      # together with the company's own events, between `from` and `to` (default 45 days back to 120 days ahead of the
      # company's current date). Each deadline carries its submissions, whether it can be filed with `calendar/submit`,
      # amended, or built with `calendar/download`, and whether its automation is on; `includeDone: false` leaves out
      # the rows that are completed, submitted or accepted.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Calendar::Types::ListCalendarRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Calendar::Types::ListCalendarResponse]
      def list(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/calendar/list",
          body: Nordlet::Calendar::Types::ListCalendarRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Calendar::Types::ListCalendarResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Reads one calendar row by `key`: the id of a company event, or `ruleKey:period` for a filing deadline with its
      # submissions.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Calendar::Types::GetCalendarRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Calendar::Types::GetCalendarResponse]
      def get(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/calendar/get",
          body: Nordlet::Calendar::Types::GetCalendarRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Calendar::Types::GetCalendarResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # With amend: true the return is filed again as a correction of the one already submitted or accepted for the
      # period; only deadlines whose `calendar/get` row has `correction` accept it. `correction` carries what that row's
      # `correction.required` and `correction.optional` name: `reason`, `reasonCode` (one of `correction.reasonCodes`),
      # `authorityReference`, the administration's own number of the filing being corrected, and `discoveredOn`, the
      # date the error was found (YYYY-MM-DD, not after the company's today); a missing required one answers 422 with
      # fieldErrors. For a deadline filed as one document per person, `documentKeys` limits the correction to those
      # documents. `device` carries the facts of the user's browser that an administration requires with the filing
      # (HMRC for the UK VAT return); a filing sent through such an administration without it fails.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Calendar::Types::SubmitCalendarRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Calendar::Types::SubmitCalendarResponse]
      def submit(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/calendar/submit",
          body: Nordlet::Calendar::Types::SubmitCalendarRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Calendar::Types::SubmitCalendarResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Builds the file of a deadline whose format Nordlet produces but whose administration takes it only through the
      # company's own account or program. Nothing is sent and no filing is recorded. `key` is `<ruleKey>:<period>` as
      # `calendar/list` returns it. A deadline filed as one document per person or flow (REK-O, Intrastat, PIT-11, FPS)
      # comes as one zip of its documents when there are several. Answers 404 for an unknown rule or an invalid period,
      # and 422 with the reason when Nordlet builds no file for the deadline.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Calendar::Types::DownloadCalendarRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Calendar::Types::DownloadCalendarResponse]
      def download(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/calendar/download",
          body: Nordlet::Calendar::Types::DownloadCalendarRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Calendar::Types::DownloadCalendarResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Creates a company event (kind `custom`) with a title, a due date, notes and a done flag.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Calendar::Types::CreateCalendarRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Calendar::Types::CreateCalendarResponse]
      def create(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/calendar/create",
          body: Nordlet::Calendar::Types::CreateCalendarRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Calendar::Types::CreateCalendarResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Changes a calendar row by `key`. A company event takes a new title, due date, notes or done flag; a filing
      # deadline (`ruleKey:period`) takes only notes and done, keeps its own title and date, and gets a stored row the
      # first time it is annotated.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Calendar::Types::UpdateCalendarRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Calendar::Types::UpdateCalendarResponse]
      def update(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/calendar/update",
          body: Nordlet::Calendar::Types::UpdateCalendarRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Calendar::Types::UpdateCalendarResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Deletes a company event by its id, or the stored notes and done mark of a filing deadline by `ruleKey:period`;
      # the deadline itself still comes from the rules.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Calendar::Types::DeleteCalendarRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Calendar::Types::DeleteCalendarResponse]
      def delete(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/calendar/delete",
          body: Nordlet::Calendar::Types::DeleteCalendarRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Calendar::Types::DeleteCalendarResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end
    end
  end
end
