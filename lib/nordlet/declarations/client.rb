# frozen_string_literal: true

module Nordlet
  module Declarations
    class Client
      # @param client [Nordlet::Internal::Http::RawClient]
      #
      # @return [void]
      def initialize(client:)
        @client = client
      end

      # Builds the Lithuanian Intrastat report of a month for one flow as the IDAIS INTRASTATReportSubmission XML:
      # dispatches from the issued sale invoices and purchase credit notes, arrivals from the registered purchase
      # invoices and sale credit notes, grouped into report items. `transactionNature`, `deliveryTerms`, `transportMode`
      # and `regionCode` are the defaults for lines without their own values; `statisticalValueRequired` adds the
      # statistical value to each item. Answers 422 when the company is not a VAT payer. With `persist`, the file is
      # stored and a submission for `lt-intrastat-arrivals` or `lt-intrastat-dispatches` is created.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::LtIntrastatComputeDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::LtIntrastatComputeDeclarationsResponse]
      def lt_intrastat_compute(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/lt/intrastat/compute",
          body: Nordlet::Declarations::Types::LtIntrastatComputeDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::LtIntrastatComputeDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Builds the i.VAZ transport document message (iVAZ1.3.3) for up to 100 issued waybills and returns the XML.
      # Answers 422 when the registration code of the company is not numeric or when a waybill is not issued. With
      # `persist`, the file is stored and a submission for `lt-ivaz` is created.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::LtIvazGenerateDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::LtIvazGenerateDeclarationsResponse]
      def lt_ivaz_generate(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/lt/ivaz/generate",
          body: Nordlet::Declarations::Types::LtIvazGenerateDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::LtIvazGenerateDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Checks the Intrastat reporting obligation of a year per flow: the value of goods traded with other Member States
      # in the previous year, the month from which reporting is due (January when that value already passed the
      # reporting threshold, else the month the cumulative value of the year passes it), whether the statistical value
      # is required, and the monthly values. Answers 422 when no thresholds are stored for the year.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::LtIntrastatObligationDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::LtIntrastatObligationDeclarationsResponse]
      def lt_intrastat_obligation(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/lt/intrastat/obligation",
          body: Nordlet::Declarations::Types::LtIntrastatObligationDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::LtIntrastatObligationDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Builds the Lithuanian i.SAF register XML of a month: `dataType` F covers both registers, S the issued sale
      # invoices only, P the registered purchase invoices only. Returns the XML without storing it;
      # `declarations/submissions/create` stores it as a submission.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::LtIsafGenerateDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::LtIsafGenerateDeclarationsResponse]
      def lt_isaf_generate(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/lt/isaf/generate",
          body: Nordlet::Declarations::Types::LtIsafGenerateDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::LtIsafGenerateDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Computes the fields of the Lithuanian VAT return FR0600 for the period of `months` months starting in `month`,
      # with the breakdown by VAT classifier behind them. `deductionPercent` is the share of input VAT deducted and is
      # written to field 28.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::LtFr0600ComputeDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::LtFr0600ComputeDeclarationsResponse]
      def lt_fr0600compute(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/lt/fr0600/compute",
          body: Nordlet::Declarations::Types::LtFr0600ComputeDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::LtFr0600ComputeDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Computes fields 5 to 7 of the monthly GPM313 from the payroll run of the month the pay was earned: the run of
      # the previous month with `payoutTiming` `next-month`, the run of the same month with `same-month`. `paymentDay`
      # decides whether the withheld tax goes to field 6 (paid by the 15th) or field 7 (after it). Fields 8 to 12 are
      # returned as zero.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::LtGpm313ComputeDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::LtGpm313ComputeDeclarationsResponse]
      def lt_gpm313compute(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/lt/gpm313/compute",
          body: Nordlet::Declarations::Types::LtGpm313ComputeDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::LtGpm313ComputeDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Computes the monthly SAM figures from the payroll run of the month: per employee the insured income, the
      # employee and employer contributions together and the resulting tariff, plus the insured count and the totals. A
      # missing run or a run still in draft is reported in the warnings.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::LtSamComputeDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::LtSamComputeDeclarationsResponse]
      def lt_sam_compute(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/lt/sam/compute",
          body: Nordlet::Declarations::Types::LtSamComputeDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::LtSamComputeDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Lists the rows of the 1-SD (employment contracts that start in the date range) or of the 2-SD (contracts that
      # ended in the range, with the final insured income and contributions from the payroll line of the termination
      # month). Answers 422 when `fromDate` is after `toDate`.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::LtSdGenerateDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::LtSdGenerateDeclarationsResponse]
      def lt_sd_generate(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/lt/sd/generate",
          body: Nordlet::Declarations::Types::LtSdGenerateDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::LtSdGenerateDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Builds the Lithuanian SAF-T (version 2.01) XML for a date range: `dataType` F is the full file, GL, SI, PI, PA,
      # MG and AS limit it to the general ledger, sale invoices, purchase invoices, payments, movements of goods or
      # asset transactions. Answers 422 when `fromDate` is after `toDate`. With `persist`, the file is stored and a
      # submission for `lt-saft` is created.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::LtSaftGenerateDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::LtSaftGenerateDeclarationsResponse]
      def lt_saft_generate(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/lt/saft/generate",
          body: Nordlet::Declarations::Types::LtSaftGenerateDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::LtSaftGenerateDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Builds an i.VAZ amendment message for up to 100 issued waybills as TransportDocumentAmendment elements.
      # `corrections` carries corrected values per waybill: `consigneePartnerId`, `unloadAddress`, `vehiclePlate`,
      # `trailerPlate`, `driverName`, `driverSurname` (the last three can be cleared with null) and line `quantity` by
      # line id; the message carries the waybill with them applied, and with `persist` they are also stored on the
      # waybill. Answers 422 when the registration code of the company is not numeric, when a waybill is not issued, or
      # when a correction names a waybill not in `waybillIds`, a waybill twice, a line not on its waybill or a consignee
      # partner the company does not have. With `persist`, the file is stored and a submission for `lt-ivaz-amendment`
      # is created.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::LtIvazAmendDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::LtIvazAmendDeclarationsResponse]
      def lt_ivaz_amend(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/lt/ivaz/amend",
          body: Nordlet::Declarations::Types::LtIvazAmendDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::LtIvazAmendDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Builds an i.VAZ cancellation message for up to 100 waybills, each with a cancellation reason code and optional
      # additional information. Answers 422 when the registration code of the company is not numeric; a waybill that was
      # never issued is reported in the warnings. With `persist`, the file is stored and a submission for
      # `lt-ivaz-cancellation` is created.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::LtIvazCancelDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::LtIvazCancelDeclarationsResponse]
      def lt_ivaz_cancel(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/lt/ivaz/cancel",
          body: Nordlet::Declarations::Types::LtIvazCancelDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::LtIvazCancelDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Computes the rows of the Lithuanian FR0564 report of a month from the issued sale invoices and credit notes with
      # the `intra_eu_b2b` or `reverse_charge` scheme: one row per buyer VAT number of another Member State, with goods
      # and services split by the type of the catalogue item. Invoices not in EUR and buyers without a valid EU VAT
      # number are left out and named in the warnings; the triangular column is always zero.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::LtFr0564ComputeDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::LtFr0564ComputeDeclarationsResponse]
      def lt_fr0564compute(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/lt/fr0564/compute",
          body: Nordlet::Declarations::Types::LtFr0564ComputeDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::LtFr0564ComputeDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Computes the rows of the annual GPM312 from the payroll runs of the payout months of the year (December of the
      # previous year to November with `payoutTiming` `next-month`, January to December with `same-month`): one row per
      # employee and payment type code, with the amount paid, the tax withheld and the rate applied.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::LtGpm312ComputeDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::LtGpm312ComputeDeclarationsResponse]
      def lt_gpm312compute(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/lt/gpm312/compute",
          body: Nordlet::Declarations::Types::LtGpm312ComputeDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::LtGpm312ComputeDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Computes the boxes of the Lithuanian annual corporate income tax return PLN204 for the fiscal year from the
      # financial statements and the tax adjustments recorded with `declarations/tax-adjustments/create`: the PLN204S
      # annex from the `non_deductible` adjustments and the PLN204Z annex from the `non_taxable_income` ones, by their
      # `code`. The small-entity rate is applied when the size criteria allow it. Answers 422 when such an adjustment
      # has no code or a code the annex does not list, or when no rate table covers the period.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::LtPln204ComputeDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::LtPln204ComputeDeclarationsResponse]
      def lt_pln204compute(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/lt/pln204/compute",
          body: Nordlet::Declarations::Types::LtPln204ComputeDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::LtPln204ComputeDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Computes the Union OSS return of a quarter from the issued invoices and credit notes with the `oss_union` VAT
      # scheme: one row per Member State of consumption and VAT rate, classified as standard or reduced, and a
      # corrections section for the credit notes that credit invoices of earlier periods. Amounts are in EUR, converted
      # at the official rate of the last day of the period. Answers 422 when the company is not established in the EU.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::EuOssComputeDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::EuOssComputeDeclarationsResponse]
      def eu_oss_compute(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/eu/oss/compute",
          body: Nordlet::Declarations::Types::EuOssComputeDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::EuOssComputeDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Computes the non-Union OSS return of a quarter (Directive 2006/112/EC art. 358a to 369k) from the issued
      # invoices and credit notes with the `oss_non_union` VAT scheme: services to consumers in the EU by a company
      # established outside it. The rows, corrections and EUR conversion are those of `declarations/eu/oss/compute`
      # (art. 365: per Member State of consumption the value without VAT and the VAT per rate; amendments of an earlier
      # return in a later one within three years; art. 366: euro at the rate of the last day of the period).
      # `memberStateOfIdentification` is the Member State the company registered with for the scheme (art. 358a(2)).
      # Answers 422 when the company is established in the EU.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::EuOssNonUnionComputeDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::EuOssNonUnionComputeDeclarationsResponse]
      def eu_oss_non_union_compute(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/eu/oss-non-union/compute",
          body: Nordlet::Declarations::Types::EuOssNonUnionComputeDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::EuOssNonUnionComputeDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Computes the IOSS return of a month from the issued invoices and credit notes with the `ioss` VAT scheme, with
      # the same rows, corrections and EUR conversion as `declarations/eu/oss/compute`. Answers 422 when the company is
      # not established in the EU.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::EuIossComputeDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::EuIossComputeDeclarationsResponse]
      def eu_ioss_compute(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/eu/ioss/compute",
          body: Nordlet::Declarations::Types::EuIossComputeDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::EuIossComputeDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Builds the monthly return of the special scheme for transfers of own goods from the warehouse transfers between
      # warehouses in two different EU Member States: one row per destination and dispatch country with the cost of the
      # goods as the taxable amount in EUR, the transfers behind the rows, and the due date. Answers 422 when the
      # company is not established in the EU.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::EuOwnGoodsTransfersComputeDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::EuOwnGoodsTransfersComputeDeclarationsResponse]
      def eu_own_goods_transfers_compute(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/eu/own-goods-transfers/compute",
          body: Nordlet::Declarations::Types::EuOwnGoodsTransfersComputeDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::EuOwnGoodsTransfersComputeDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Lists the transactions of a date range that fall under EU digital reporting: issued sale invoices and credit
      # notes with the `intra_eu_b2b` or `reverse_charge` scheme to EU customers, and registered purchase invoices from
      # suppliers in other Member States whose lines carry a self-assessed VAT classifier. Each transaction names the
      # article it is reported under, the Member State it is reported to, its deadline and the data still missing.
      # Answers 422 when the company is not identified for VAT in the EU.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::EuDigitalReportingListDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::EuDigitalReportingListDeclarationsResponse]
      def eu_digital_reporting_list(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/eu/digital-reporting/list",
          body: Nordlet::Declarations::Types::EuDigitalReportingListDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::EuDigitalReportingListDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Which platform sellers are reportable for the year (Council Directive (EU) 2021/514, Annex V; for a UK company,
      # the HMRC digital platform reporting rules and the jurisdictions HMRC lists as reportable for the year) and why
      # the others are excluded, the data still missing, and how the company files the report in its Member State or
      # with HMRC.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::EuDac7PreviewDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::EuDac7PreviewDeclarationsResponse]
      def eu_dac7preview(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/eu/dac7/preview",
          body: Nordlet::Declarations::Types::EuDac7PreviewDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::EuDac7PreviewDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Builds the DAC7 (DPI) XML report of a year for the Member State of the company, or the HMRC digital platform
      # report (OECD DPI XML 1.0, file name equal to the MessageRefId) for a UK company, and returns it base64-encoded
      # with the file name the administration expects. Answers 422 when no DAC7 filing channel exists for the company
      # country. The sellers and the missing data behind it come from `declarations/eu/dac7/preview`.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::EuDac7XMLDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::EuDac7XMLDeclarationsResponse]
      def eu_dac7xml(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/eu/dac7/xml",
          body: Nordlet::Declarations::Types::EuDac7XMLDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::EuDac7XMLDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Sums the cross-border sales to EU consumers (invoices under the `oss_union` scheme, and domestic-scheme invoices
      # to partners without a VAT number in another Member State) of the current and the preceding calendar year as of
      # `date` (default: the current date of the company) and compares both with the EUR 10 000 distance sales
      # threshold.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::EuDistanceSalesThresholdGetDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::EuDistanceSalesThresholdGetDeclarationsResponse]
      def eu_distance_sales_threshold_get(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/eu/distance-sales-threshold/get",
          body: Nordlet::Declarations::Types::EuDistanceSalesThresholdGetDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::EuDistanceSalesThresholdGetDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Sums the turnover of the company within the Union (issued invoices and credit notes other than export and
      # out-of-scope supplies) for the current and the previous calendar year as of `date` (default: the current date of
      # the company) and compares it with the EUR 100 000 cap of the cross-border SME scheme. The status is
      # `not_applicable` for a registered VAT payer, otherwise `below`, `approaching` or `exceeded`.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::EuUnionTurnoverGetDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::EuUnionTurnoverGetDeclarationsResponse]
      def eu_union_turnover_get(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/eu/union-turnover/get",
          body: Nordlet::Declarations::Types::EuUnionTurnoverGetDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::EuUnionTurnoverGetDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Builds the quarterly report of the cross-border SME scheme: the value of the issued supplies within the Union
      # per Member State of supply (the VAT country of the invoice, else the country of the partner, else the home
      # country), in the base currency of the company. Supplies that resolve to a non-EU country are left out and named
      # in the warnings.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::EuSmeCrossBorderReportComputeDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::EuSmeCrossBorderReportComputeDeclarationsResponse]
      def eu_sme_cross_border_report_compute(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/eu/sme-cross-border-report/compute",
          body: Nordlet::Declarations::Types::EuSmeCrossBorderReportComputeDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::EuSmeCrossBorderReportComputeDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Returns the stored table of national SME VAT exemption thresholds per Member State, with sector thresholds and
      # intra-EU acquisition triggers where recorded, and the national and Union-wide caps of the directive. No company
      # data is read.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::EuSmeThresholdsListDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::EuSmeThresholdsListDeclarationsResponse]
      def eu_sme_thresholds_list(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/eu/sme-thresholds/list",
          body: Nordlet::Declarations::Types::EuSmeThresholdsListDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::EuSmeThresholdsListDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Compares the gross turnover of the company in the current calendar year as of `date` (default: the current date
      # of the company) with the national SME exemption threshold of its country. The status is `not_applicable` for a
      # registered VAT payer, `unknown` when no threshold is on file or its currency differs from the base currency,
      # otherwise `below`, `approaching` or `exceeded`; when the country has an intra-EU acquisitions trigger, the
      # acquisitions from and services to other Member States are compared with it too.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::EuSmeThresholdGetDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::EuSmeThresholdGetDeclarationsResponse]
      def eu_sme_threshold_get(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/eu/sme-threshold/get",
          body: Nordlet::Declarations::Types::EuSmeThresholdGetDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::EuSmeThresholdGetDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Lists the national VAT return forms Nordlet can compute, with the country, form key, form name, filing frequency
      # and source.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::EuVatReturnPacksListDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::EuVatReturnPacksListDeclarationsResponse]
      def eu_vat_return_packs_list(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/eu/vat-return/packs/list",
          body: Nordlet::Declarations::Types::EuVatReturnPacksListDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::EuVatReturnPacksListDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Computes the national VAT return of `countryCode` for the period of `months` months starting in `month`, as the
      # numbered boxes of the form with labels and amounts. Answers 422 when no return pack is registered for the
      # country; the packs are listed by `declarations/eu/vat-return/packs/list`.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::EuVatReturnComputeDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::EuVatReturnComputeDeclarationsResponse]
      def eu_vat_return_compute(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/eu/vat-return/compute",
          body: Nordlet::Declarations::Types::EuVatReturnComputeDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::EuVatReturnComputeDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Generate the Polish JPK_V7M(3) file (VAT declaration with evidence) for a month, per the MF schema in force
      # since February 2026. Amounts must already be in PLN; a row carries the KSeF number stored on its invoice
      # (NrKSeF) and is marked BFK when the invoice has none. Review the warnings before submitting via
      # e-dokumenty.mf.gov.pl.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::PlJpkV7MGenerateDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::PlJpkV7MGenerateDeclarationsResponse]
      def pl_jpk_v7m_generate(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/pl/jpk-v7m/generate",
          body: Nordlet::Declarations::Types::PlJpkV7MGenerateDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::PlJpkV7MGenerateDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Build the rows of the Polish recapitulative statement VAT-UE for a month: section C intra-Community supplies of
      # goods, section D intra-Community acquisitions, section E services taxed where the customer is established.
      # Amounts are full złoty per counterparty. The VAT-UE(5) file itself goes out from the EU sales list deadline in
      # the calendar.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::PlVatUeGenerateDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::PlVatUeGenerateDeclarationsResponse]
      def pl_vat_ue_generate(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/pl/vat-ue/generate",
          body: Nordlet::Declarations::Types::PlVatUeGenerateDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::PlVatUeGenerateDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Build the rows of the Polish INTRASTAT declaration for a month, arrivals or dispatches, grouped by CN code,
      # partner country, country of origin, partner VAT number, nature of transaction, transport and delivery terms.
      # Values are whole złoty converted at the invoice rate; credit notes with goods lines are returns (code 21).
      # Answers 422 naming the lines when an intra-EU goods line has no CN code: a product item without an eight-digit
      # `cnCode`, or a line without a product item whose VAT type is an intra-EU supply or acquisition of goods; lines
      # of a triangular trade in which the company is the intermediary are left out. The IST message itself goes out
      # from the Intrastat deadline in the calendar.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::PlIntrastatGenerateDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::PlIntrastatGenerateDeclarationsResponse]
      def pl_intrastat_generate(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/pl/intrastat/generate",
          body: Nordlet::Declarations::Types::PlIntrastatGenerateDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::PlIntrastatGenerateDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # List the invoices KSeF holds for this company as the buyer, for a window of acquisition timestamps. Each row
      # carries the KSeF number and, when the document number matches a registered purchase invoice, the invoice it
      # belongs to.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::PlKsefReceivedListDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::PlKsefReceivedListDeclarationsResponse]
      def pl_ksef_received_list(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/pl/ksef/received/list",
          body: Nordlet::Declarations::Types::PlKsefReceivedListDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::PlKsefReceivedListDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Read one invoice out of KSeF by its national number. With a purchase invoice given, the KSeF number is written
      # onto that invoice, which is what makes the purchase row of JPK_V7M carry NrKSeF instead of the BFK marker.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::PlKsefReceivedFetchDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::PlKsefReceivedFetchDeclarationsResponse]
      def pl_ksef_received_fetch(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/pl/ksef/received/fetch",
          body: Nordlet::Declarations::Types::PlKsefReceivedFetchDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::PlKsefReceivedFetchDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Run one step of the download of the invoices KSeF holds for this company as the buyer: a finished export package
      # is read and each invoice in it is stored as a capture (`capture/documents/list`, provider `ksef`) with its draft
      # and the matched supplier, or its KSeF number is written onto the registered purchase invoice of the same
      # supplier and document number; then the next export is started from where the last one ended. `state` is
      # `started` or `pending` while KSeF builds the package (call again later) and `done` when a package was read. The
      # same step runs on a schedule for every company whose KSeF settings use the direct transport. The first run
      # starts at the moment it runs; `from` starts the download at an earlier moment, at most 100 days back. Emits
      # `document_capture.ksef_received` for each stored invoice. Answers 422 when KSeF is not set up with the direct
      # transport.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::PlKsefReceivedSyncDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::PlKsefReceivedSyncDeclarationsResponse]
      def pl_ksef_received_sync(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/pl/ksef/received/sync",
          body: Nordlet::Declarations::Types::PlKsefReceivedSyncDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::PlKsefReceivedSyncDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # The UPO for a KSeF session. KSeF issues one receipt per session rather than per invoice, so the session
      # reference number from the send is what identifies it.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::PlKsefReceiptDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::PlKsefReceiptDeclarationsResponse]
      def pl_ksef_receipt(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/pl/ksef/receipt",
          body: Nordlet::Declarations::Types::PlKsefReceiptDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::PlKsefReceiptDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # The differences between the accounting result and the taxable profit: non-deductible expenses, income added to
      # or left out of the tax base, extra deductible expenses, donations, losses carried forward, reliefs and tax
      # credits. The annual corporate income tax return is built from them.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::TaxAdjustmentsListDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::TaxAdjustmentsListDeclarationsResponse]
      def tax_adjustments_list(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/tax-adjustments/list",
          body: Nordlet::Declarations::Types::TaxAdjustmentsListDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::TaxAdjustmentsListDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Records a tax adjustment of one kind for a tax year, with an optional form `code`. Answers 422 when the amount
      # is zero.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::TaxAdjustmentsCreateDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::TaxAdjustmentsCreateDeclarationsResponse]
      def tax_adjustments_create(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/tax-adjustments/create",
          body: Nordlet::Declarations::Types::TaxAdjustmentsCreateDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::TaxAdjustmentsCreateDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Changes the kind, code, amount or description of a recorded tax adjustment; fields left out keep their value and
      # an empty `code` clears it. Answers 422 when the new amount is zero.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::TaxAdjustmentsUpdateDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::TaxAdjustmentsUpdateDeclarationsResponse]
      def tax_adjustments_update(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/tax-adjustments/update",
          body: Nordlet::Declarations::Types::TaxAdjustmentsUpdateDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::TaxAdjustmentsUpdateDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Deletes a recorded tax adjustment.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::TaxAdjustmentsDeleteDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::TaxAdjustmentsDeleteDeclarationsResponse]
      def tax_adjustments_delete(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/tax-adjustments/delete",
          body: Nordlet::Declarations::Types::TaxAdjustmentsDeleteDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::TaxAdjustmentsDeleteDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # What the company has paid the administration towards a tax before the return is filed: payments on account, tax
      # withheld at source by others, a final settlement, and a refund received. Returns report these on their own
      # lines, so the amount they ask for is the balance.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::TaxPaymentsListDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::TaxPaymentsListDeclarationsResponse]
      def tax_payments_list(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/tax-payments/list",
          body: Nordlet::Declarations::Types::TaxPaymentsListDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::TaxPaymentsListDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Records a payment made towards a tax (`tax`) of a year, and of a month when given, as an advance payment, tax
      # withheld by others, a final settlement or a refund received. Answers 422 when the amount is zero.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::TaxPaymentsCreateDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::TaxPaymentsCreateDeclarationsResponse]
      def tax_payments_create(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/tax-payments/create",
          body: Nordlet::Declarations::Types::TaxPaymentsCreateDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::TaxPaymentsCreateDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Changes the kind, amount, payment date, reference or description of a recorded tax payment; fields left out keep
      # their value and an empty `reference` clears it. Answers 422 when the new amount is zero, and 409 when the kind
      # or amount of a payment booked from a bank transaction (`bank/transactions/post`) changes.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::TaxPaymentsUpdateDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::TaxPaymentsUpdateDeclarationsResponse]
      def tax_payments_update(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/tax-payments/update",
          body: Nordlet::Declarations::Types::TaxPaymentsUpdateDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::TaxPaymentsUpdateDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Deletes a recorded tax payment. Answers 409 when the payment is booked from a bank transaction
      # (`bank/transactions/post`).
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::TaxPaymentsDeleteDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::TaxPaymentsDeleteDeclarationsResponse]
      def tax_payments_delete(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/tax-payments/delete",
          body: Nordlet::Declarations::Types::TaxPaymentsDeleteDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::TaxPaymentsDeleteDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Sets the provisional pro-rata percentage of the company for a calendar year (`fiscalYear`). Purchase lines on a
      # VAT type marked pro-rata (`prorata`) deduct that share of their VAT, book the rest into the line's expense, and
      # the VAT returns declare only the deductible part. Without a percentage for the year such a line deducts 100 %
      # and `purchases/invoices/register` answers the warning `prorata_not_set`. Setting it again replaces the
      # percentage for documents registered afterwards; documents already registered are not changed. The year-end
      # adjustment to the definitive pro-rata is `declarations/vat-prorata/adjustment/get` and `post`.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::VatProrataSetDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::VatProrataSetDeclarationsResponse]
      def vat_prorata_set(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/vat-prorata/set",
          body: Nordlet::Declarations::Types::VatProrataSetDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::VatProrataSetDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Answers the percentage set with `declarations/vat-prorata/set` for the fiscal year; 404 when none is set.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::VatProrataGetDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::VatProrataGetDeclarationsResponse]
      def vat_prorata_get(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/vat-prorata/get",
          body: Nordlet::Declarations::Types::VatProrataGetDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::VatProrataGetDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Computes the definitive pro-rata of a calendar year and the adjustment of the VAT deducted at the provisional
      # pro-rata (Codul fiscal art. 300 alin. (8), (12) and (14)), for a Romanian company. `computedPercent` is the
      # supplies of the year with the right of deduction (D300 rows 1, 3, 9-11, 13, 14, 16-18 and the regularisations)
      # over those plus the supplies without it (row 15), net of credit notes and of the sale invoices of disposed fixed
      # assets (alin. (7) lit. a)), rounded up to the next whole percent. `definitivePercent` in the body replaces it,
      # for the exclusions Nordlet does not detect or a special pro-rata (alin. (16)). `proRataVat` is the VAT of the
      # year's purchase lines on pro-rata VAT types before the pro-rata, `deductedVat` what the VAT returns deducted at
      # the provisional percentage, `adjustment` the definitive deductible VAT less `deductedVat` (positive: more VAT to
      # deduct). 422 for a company outside Romania.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::VatProrataAdjustmentGetDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::VatProrataAdjustmentGetDeclarationsResponse]
      def vat_prorata_adjustment_get(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/vat-prorata/adjustment/get",
          body: Nordlet::Declarations::Types::VatProrataAdjustmentGetDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::VatProrataAdjustmentGetDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Posts the `adjustment` of `declarations/vat-prorata/adjustment/get` as a journal transaction (`documentType`
      # `vat_prorata_adjustment`, `documentId` the year) dated 31 December: a positive adjustment debits the
      # `purchases.vatReceivable` posting rule account and credits `accountCode`, a negative one the other way round.
      # The D300 of the period that contains 31 December declares it in row 34 (`R31_2`, Ajustări conform pro-rata), as
      # Codul fiscal art. 300 alin. (14) lit. b) and the OPANAF 174/2026 instructions say. 422 when there is no
      # adjustment or it is zero, for a company outside Romania and for an account that is missing or not postable; 409
      # when the period is locked and when the year already has an adjustment that is not reversed (reverse it with
      # `ledger/journal/transactions/reverse`).
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::VatProrataAdjustmentPostDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::VatProrataAdjustmentPostDeclarationsResponse]
      def vat_prorata_adjustment_post(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/vat-prorata/adjustment/post",
          body: Nordlet::Declarations::Types::VatProrataAdjustmentPostDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::VatProrataAdjustmentPostDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Lists the percentages set with `declarations/vat-prorata/set`, oldest fiscal year first.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::VatProrataListDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::VatProrataListDeclarationsResponse]
      def vat_prorata_list(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/vat-prorata/list",
          body: Nordlet::Declarations::Types::VatProrataListDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::VatProrataListDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Whether the general meeting adopted the annual accounts and on which date, the date the accounts were prepared,
      # and which directors signed them. The annual accounts filed with the trade register are built from these facts.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::AnnualAccountsGetDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::AnnualAccountsGetDeclarationsResponse]
      def annual_accounts_get(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/annual-accounts/get",
          body: Nordlet::Declarations::Types::AnnualAccountsGetDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::AnnualAccountsGetDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Creates or replaces the record of a year: whether and when the accounts were adopted, when they were prepared,
      # whether they were audited (with the qualification flag and the auditor report date) or the auditor was not
      # elected, the report texts and the appropriation of the result. Answers 422 when `adopted` is true without
      # `adoptionDate`, when the adoption date is not after 31 December of the year, or when the date of preparation is
      # after the adoption date.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::AnnualAccountsSetDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::AnnualAccountsSetDeclarationsResponse]
      def annual_accounts_set(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/annual-accounts/set",
          body: Nordlet::Declarations::Types::AnnualAccountsSetDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::AnnualAccountsSetDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Adds a director to the signatures of the annual accounts of the year: signed, with the date and place of
      # signature, or not signed, with the reason. Answers 422 when no annual accounts record exists for the year
      # (`declarations/annual-accounts/set` first), when a signed entry lacks the date or the place, or when an unsigned
      # entry lacks the reason.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::AnnualAccountsSignaturesCreateDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::AnnualAccountsSignaturesCreateDeclarationsResponse]
      def annual_accounts_signatures_create(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/annual-accounts/signatures/create",
          body: Nordlet::Declarations::Types::AnnualAccountsSignaturesCreateDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::AnnualAccountsSignaturesCreateDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Replaces the name, type and signing facts of a recorded director signature. Answers 422 when a signed entry
      # lacks the date or the place of signature, or when an unsigned entry lacks the reason.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::AnnualAccountsSignaturesUpdateDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::AnnualAccountsSignaturesUpdateDeclarationsResponse]
      def annual_accounts_signatures_update(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/annual-accounts/signatures/update",
          body: Nordlet::Declarations::Types::AnnualAccountsSignaturesUpdateDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::AnnualAccountsSignaturesUpdateDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Deletes a recorded director signature.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::AnnualAccountsSignaturesDeleteDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::AnnualAccountsSignaturesDeleteDeclarationsResponse]
      def annual_accounts_signatures_delete(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/annual-accounts/signatures/delete",
          body: Nordlet::Declarations::Types::AnnualAccountsSignaturesDeleteDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::AnnualAccountsSignaturesDeleteDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Adds a profit distribution decision (decision date, kind, amount, description) to the annual accounts record of
      # the year. Answers 422 when no annual accounts record exists for the year.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::AnnualAccountsDistributionsCreateDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::AnnualAccountsDistributionsCreateDeclarationsResponse]
      def annual_accounts_distributions_create(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/annual-accounts/distributions/create",
          body: Nordlet::Declarations::Types::AnnualAccountsDistributionsCreateDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::AnnualAccountsDistributionsCreateDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Replaces the decision date, kind, amount and description of a recorded profit distribution.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::AnnualAccountsDistributionsUpdateDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::AnnualAccountsDistributionsUpdateDeclarationsResponse]
      def annual_accounts_distributions_update(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/annual-accounts/distributions/update",
          body: Nordlet::Declarations::Types::AnnualAccountsDistributionsUpdateDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::AnnualAccountsDistributionsUpdateDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Deletes a recorded profit distribution.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::AnnualAccountsDistributionsDeleteDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::AnnualAccountsDistributionsDeleteDeclarationsResponse]
      def annual_accounts_distributions_delete(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/annual-accounts/distributions/delete",
          body: Nordlet::Declarations::Types::AnnualAccountsDistributionsDeleteDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::AnnualAccountsDistributionsDeleteDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Links a file uploaded through files/upload (its storageKey) to the annual accounts of the year as the notes, the
      # management report, the auditor statement, the profit appropriation resolution, the approval certificate, the
      # general data sheet, the full report as a pdf, or another document. Deposits that must carry these documents take
      # them from here.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::AnnualAccountsAttachmentsAddDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::AnnualAccountsAttachmentsAddDeclarationsResponse]
      def annual_accounts_attachments_add(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/annual-accounts/attachments/add",
          body: Nordlet::Declarations::Types::AnnualAccountsAttachmentsAddDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::AnnualAccountsAttachmentsAddDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Removes the attachment from the annual accounts and deletes its file record and the stored bytes.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::AnnualAccountsAttachmentsDeleteDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::AnnualAccountsAttachmentsDeleteDeclarationsResponse]
      def annual_accounts_attachments_delete(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/annual-accounts/attachments/delete",
          body: Nordlet::Declarations::Types::AnnualAccountsAttachmentsDeleteDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::AnnualAccountsAttachmentsDeleteDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Compute the company income tax return TD4 of a tax year from the ledger and the recorded tax adjustments: the
      # accounting profit, the add-backs, deductions, capital allowances and losses brought forward, the chargeable
      # income, the corporation tax at the rate of the year and the double tax relief, as the fields the company keys
      # into TAXISnet or Tax For All. The Tax Department publishes no upload layout for the TD4; the XML is a working
      # file.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::CyTd4GenerateDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::CyTd4GenerateDeclarationsResponse]
      def cy_td4generate(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/cy/td4/generate",
          body: Nordlet::Declarations::Types::CyTd4GenerateDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::CyTd4GenerateDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Build the annual return HE32 of a year: the figures the Registrar’s e-filing screens ask for (company number,
      # registered office, made-up-to date, share capital, register of members, directors and secretary, annual general
      # meeting date, the accounts summary), the working file, and the printed form HE32(I) filled in as a PDF for
      # signing and for keying into the Registrar’s system, which takes the return only through its own screens.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::CyHe32GenerateDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::CyHe32GenerateDeclarationsResponse]
      def cy_he32generate(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/cy/he32/generate",
          body: Nordlet::Declarations::Types::CyHe32GenerateDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::CyHe32GenerateDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Build one of the German returns that ELSTER accepts only through a licensed ERiC transmission (E-Bilanz,
      # Körperschaftsteuer, Gewerbesteuer with its Zerlegungserklärung, annual VAT return, Lohnsteuer-Anmeldung,
      # Lohnsteuerbescheinigung) for the company to send through its own ELSTER-capable program, or the Anlage EÜR with
      # the Anlage AVEÜR of a cash-basis company as a UTF-8 CSV file of its Zeilen and Kennzahlen (`de-euer`, 422 for a
      # company without the cash-basis flag). The period is the year, or YYYY-MM for the monthly Lohnsteuer-Anmeldung.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::DeReturnsGenerateDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::DeReturnsGenerateDeclarationsResponse]
      def de_returns_generate(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/de/returns/generate",
          body: Nordlet::Declarations::Types::DeReturnsGenerateDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::DeReturnsGenerateDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # The Anlage EÜR and the Anlage AVEÜR of a year for a company that determines its profit on a cash basis (§ 4 Abs.
      # 3 EStG), as the Zeilen and Kennzahlen of the official 2025 forms with their amounts: the receipts and payments
      # of the year from the invoice payments (each payment split over the lines of its invoice), the payroll and tax
      # payments and the journal transactions on cash and bank accounts, and the asset register for the Anlage AVEÜR and
      # the AfA. Accounts are placed on the Zeilen through the de-euer statement scheme (ledger/statement-rows/set).
      # Refused with 422 for a company without the cash-basis flag.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::DeEuerGetDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::DeEuerGetDeclarationsResponse]
      def de_euer_get(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/de/euer/get",
          body: Nordlet::Declarations::Types::DeEuerGetDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::DeEuerGetDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # The facts of one year that the German annual returns (Körperschaftsteuer, Gewerbesteuer, Umsatzsteuererklärung)
      # need and the ledger does not hold: changes of shareholders, contracts with shareholders, the tax contribution
      # account, loss carry-back, the donation carry-forward, the business premises with the municipalities for the
      # apportionment of the trade tax, the land values or property tax and the participations for the trade tax
      # additions and reductions, the foreign income per country for the Anlage AESt, the date of leaving the
      # small-business scheme, the Anlage UN answers of a company seated abroad and, for a cash-basis company, the kind
      # of income and the withdrawals and contributions of the owner for the Anlage EÜR. A key that is absent has not
      # been answered.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::DeReturnFactsGetDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::DeReturnFactsGetDeclarationsResponse]
      def de_return_facts_get(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/de/return-facts/get",
          body: Nordlet::Declarations::Types::DeReturnFactsGetDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::DeReturnFactsGetDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Replace the facts of one year for the German annual returns. The returns built afterwards read them; a key left
      # out stays unanswered.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::DeReturnFactsSetDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::DeReturnFactsSetDeclarationsResponse]
      def de_return_facts_set(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/de/return-facts/set",
          body: Nordlet::Declarations::Types::DeReturnFactsSetDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::DeReturnFactsSetDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Build the DEÜV notifications of a month (Anmeldung for every start, Abmeldung for every leaving, in December the
      # Jahresmeldung for everyone employed on 31 December) as DSME records with the DBME, DBNA, DBGB and DBAN blocks of
      # Anlage 4 in force from 2026, from the approved payroll runs and the employee record, for the company's own
      # transmission channel.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::DeDeuevGenerateDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::DeDeuevGenerateDeclarationsResponse]
      def de_deuev_generate(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/de/deuev/generate",
          body: Nordlet::Declarations::Types::DeDeuevGenerateDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::DeDeuevGenerateDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Build the monthly contribution statement to the health insurers (Beitragsnachweis) from the payroll run: one
      # fixed-length record BW02 per insurer, in the record layout in force from 2026, ready for the company's own
      # transmission channel.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::DeBeitragsnachweisGenerateDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::DeBeitragsnachweisGenerateDeclarationsResponse]
      def de_beitragsnachweis_generate(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/de/beitragsnachweis/generate",
          body: Nordlet::Declarations::Types::DeBeitragsnachweisGenerateDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::DeBeitragsnachweisGenerateDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Compute the oplysningsskema for selskaber (selskabsselvangivelsen) of an income year from the ledger and the
      # recorded tax adjustments: accounting result before tax, tax adjustments, losses carried forward, taxable income,
      # the 22 % corporation tax, reliefs and the balance, as the rubrikker the company keys into TastSelv Selskabsskat
      # (DIAS). Skatteforvaltningen publishes no file format for the return; the XML is a working file.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::DkSelskabsskatGenerateDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::DkSelskabsskatGenerateDeclarationsResponse]
      def dk_selskabsskat_generate(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/dk/selskabsskat/generate",
          body: Nordlet::Declarations::Types::DkSelskabsskatGenerateDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::DkSelskabsskatGenerateDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # The figures of TSD annexes 4 (fringe benefits), 5 (gifts, donations and entertainment costs) and 6 (non-business
      # expenses and other payments) entered for a month, and the annexes Nordlet calculates from them: the calculated
      # codes, the income tax added to code 114 and the social tax (code 4180) added to code 115. Annex 5 sums the year:
      # the gifts to listed persons and the entertainment costs of the earlier months, and the personalised social-taxed
      # payments of annex 1 from the payroll runs paid in the year so far. The `ee-cit-return` file carries the annexes
      # next to annex 7. From 2025 (rate 22/78).
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::EeTsdAnnexesGetDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::EeTsdAnnexesGetDeclarationsResponse]
      def ee_tsd_annexes_get(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/ee/tsd-annexes/get",
          body: Nordlet::Declarations::Types::EeTsdAnnexesGetDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::EeTsdAnnexesGetDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Replace the figures of TSD annexes 4, 5 and 6 for a month; an annex left out is not filed that month, and a body
      # with no annex removes the month. Amounts are the figures the form asks the company to enter; Nordlet calculates
      # the rest (4060, 4070, 4080, 4090, 4140, 4170, 4180, 4181; 5020, 5030 or 5050, 5060 to 5090, 5110 to 5170, 5190;
      # 6000, 6140 to 6170) and refuses (422) a month whose figures do not compute. Annex 5 part II
      # (`listedPersonTaxableGifts`, 5180) is for a person on the TuMS § 11 lg 1 list and excludes part I.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::EeTsdAnnexesSetDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::EeTsdAnnexesSetDeclarationsResponse]
      def ee_tsd_annexes_set(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/ee/tsd-annexes/set",
          body: Nordlet::Declarations::Types::EeTsdAnnexesSetDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::EeTsdAnnexesSetDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Build, without sending, the employment register (töötamise register) entry for an employment contract: the start
      # of work, or its end with the reason recorded on the contract, as the TOOTREG v2 XML that
      # `employment-register/send` sends to e-MTA over X-tee.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::EeEmploymentRegisterGenerateDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::EeEmploymentRegisterGenerateDeclarationsResponse]
      def ee_employment_register_generate(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/ee/employment-register/generate",
          body: Nordlet::Declarations::Types::EeEmploymentRegisterGenerateDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::EeEmploymentRegisterGenerateDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Send one employment register (töötamise register) entry for an employment contract to e-MTA over X-tee: the
      # start of work, or its end with the reason recorded on the contract.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::EeEmploymentRegisterSendDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::EeEmploymentRegisterSendDeclarationsResponse]
      def ee_employment_register_send(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/ee/employment-register/send",
          body: Nordlet::Declarations::Types::EeEmploymentRegisterSendDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::EeEmploymentRegisterSendDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Nordlet's declaración responsable for its VERI*FACTU invoicing system (Orden HAC/1177/2024, art. 15), as a PDF
      # and as plain text.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::EsVerifactuDeclaracionResponsableDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::EsVerifactuDeclaracionResponsableDeclarationsResponse]
      def es_verifactu_declaracion_responsable(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/es/verifactu/declaracion-responsable",
          body: Nordlet::Declarations::Types::EsVerifactuDeclaracionResponsableDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::EsVerifactuDeclaracionResponsableDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Calculates a Hungarian termination payroll settlement (Mt. 69-70. §, 77. §, 115-125. §, 136. § (3), 148-151. §):
      # splits worked days and release-from-work-duties periods (felmentési idő) across calendar months and scheduled
      # base-salary changes (e.g. a 1 January raise during a December-to-January notice period), adds the 6-month
      # wage-supplement daily average, pro-rates unused annual leave for every open year and values it at the exit
      # távolléti díj, computes statutory severance when applicable, and returns both a full tax preview on `payDate`
      # (SZJA, TB, szocho or KIVA) and ready-to-pass `gross` + period-tagged `additions` (`periodFrom`/`periodTo`) for
      # `payroll/runs/create` so the monthly 2608/2708 filing automatically splits 2608M-08 and 2608M-09-02 across
      # insurance periods.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::HuTerminationCalculateDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::HuTerminationCalculateDeclarationsResponse]
      def hu_termination_calculate(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/hu/termination/calculate",
          body: Nordlet::Declarations::Types::HuTerminationCalculateDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::HuTerminationCalculateDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Builds the complete Hungarian statutory termination certificate pack (kilépő igazolások) from approved payroll
      # runs, incapacity records, and leave balances, with optional pre-issuance overrides for non-payroll data: (1)
      # complete numbered Foglalkoztatási igazolás (Flt. 36/A. § (2) points 1-14 including employer TEÁOR code, natural
      # personal details, prior 4 calendar quarters TB base and fractional insured months, termination wage, absence
      # fee, other entitlements, severance, paternity/parental leave, TB payer site declaration, and explicit >30-day
      # unpaid leave declaration), (2) NAV Adatlap (Szja tv. 46. § (5)), (3) Szabadság elszámolás (Mt. 115-125. §), (4)
      # period-separated Járulékigazolás (Tbj.), (5) Tartozás- és letiltási igazolás (Vht. 78. §), and (6) separate
      # Adatlap a bírósági végzéssel meghatározott tartási kötelezettségekről (Vht. 78. §). Pass `includeHtml: true` to
      # receive a print-ready UTF-8 HTML document.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::HuTerminationCertificatesDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::HuTerminationCertificatesDeclarationsResponse]
      def hu_termination_certificates(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/hu/termination/certificates",
          body: Nordlet::Declarations::Types::HuTerminationCertificatesDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::HuTerminationCertificatesDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Previews Hungarian KIVA (kisvállalati adó, Katv., 10% rate) figures for either a quarterly advance
      # (`YYYY-Q1`..`YYYY-Q4`) or an annual settlement (`YYYY`) before generating the `26KIVA` ÁNYK XML via
      # `declarations/calendar/submit`.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::HuKivaPreviewDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::HuKivaPreviewDeclarationsResponse]
      def hu_kiva_preview(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/hu/kiva/preview",
          body: Nordlet::Declarations::Types::HuKivaPreviewDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::HuKivaPreviewDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Build the Form CT1 of an accounting year as the ROS version 26 XML and the accompanying financial statements as
      # inline XBRL on the FRS 102 Irish Extension 2026 taxonomy Revenue accepts, both from the ledger, the recorded tax
      # adjustments, the annual accounts record and the officers, for upload through the company’s own ROS account. Says
      # whether the company is above the iXBRL deferral limits (balance sheet total €4.4 million, turnover €8.8 million,
      # 50 employees).
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::IeCt1GenerateDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::IeCt1GenerateDeclarationsResponse]
      def ie_ct1generate(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/ie/ct1/generate",
          body: Nordlet::Declarations::Types::IeCt1GenerateDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::IeCt1GenerateDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Build the working paper for the Form B1 annual return of a financial year - company details, registered office,
      # directors and secretary recorded with officers/create, the members recorded with ledger/owners/create, the
      # issued share capital and the figures of the financial statements - in the order the CORE screens ask for them.
      # The CRO publishes no file format for the B1, so it is keyed into CORE.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::IeB1GenerateDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::IeB1GenerateDeclarationsResponse]
      def ie_b1generate(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/ie/b1/generate",
          body: Nordlet::Declarations::Types::IeB1GenerateDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::IeB1GenerateDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Build the Return of Trading Details of a calendar year from the issued sale documents and the registered
      # purchase invoices: the net value of supplies, intra-Community acquisitions, purchases for resale and purchases
      # not for resale, in whole euro, by Irish VAT rate, in the order the ROS screen asks for them. Revenue publishes
      # no upload format for the RTD, so the figures are keyed into ROS; `xml` is a working paper, not a file ROS
      # accepts.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::IeRtdGenerateDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::IeRtdGenerateDeclarationsResponse]
      def ie_rtd_generate(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/ie/rtd/generate",
          body: Nordlet::Declarations::Types::IeRtdGenerateDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::IeRtdGenerateDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Build the TD16-TD19 integration document for a registered purchase invoice and send it to the Sistema di
      # Interscambio. Since July 2022 a purchase from a supplier established abroad is reported this way instead of the
      # esterometro. The Italian VAT rate to self-assess is a judgement about the supply: pass vatRatePercent unless the
      # purchase lines already carry it, otherwise the request is refused rather than guessed. The document type is
      # `tipoDocumento` when given, else the one the VAT types of the lines name (TD17-*, TD18-*, TD19-*; 422 when the
      # lines name different ones), else TD18 or TD19 for catalog products and TD17 otherwise. Lines whose VAT type is
      # import VAT paid at customs are left out, and a purchase with only such lines is refused with 422: the customs
      # declaration documents it (art. 77 c. 4 of the Testo unico IVA, DLgs 10/2026).
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::ItSdiPurchaseSendDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::ItSdiPurchaseSendDeclarationsResponse]
      def it_sdi_purchase_send(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/it/sdi/purchase-send",
          body: Nordlet::Declarations::Types::ItSdiPurchaseSendDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::ItSdiPurchaseSendDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Render the TD16-TD19 integration document for a registered purchase invoice without sending it, so the rate and
      # the document type can be checked first. The document type and the customs lines are decided as in
      # `declarations/it/sdi/purchase-send`.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::ItSdiPurchasePreviewDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::ItSdiPurchasePreviewDeclarationsResponse]
      def it_sdi_purchase_preview(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/it/sdi/purchase-preview",
          body: Nordlet::Declarations::Types::ItSdiPurchasePreviewDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::ItSdiPurchasePreviewDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Compute the TFR of each employee in the approved payroll run of `year` and `month`: the quota is the TFR base
      # divided by 13.5 (art. 2120 c. 2 c.c.), less the 0.50% contribution of art. 3 L. 297/1982 on the base of the
      # employee's INPS IVS contribution. The TFR base is the pay of the period (`retribuzione`), the tredicesima, the
      # quattordicesima and the benefit in kind; other payment types count only when listed in `includePaymentTypes`,
      # because art. 2120 c. 3 counts a payment only when it is not occasional and the collective agreement may say
      # otherwise (tips and the TFR paid out are refused). `destination` is the employee option `itTfrDestinazione`:
      # `azienda` (default, kept in the company), `fondo-tesoreria` or `previdenza-complementare`.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::ItTfrAccrualComputeDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::ItTfrAccrualComputeDeclarationsResponse]
      def it_tfr_accrual_compute(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/it/tfr/accrual/compute",
          body: Nordlet::Declarations::Types::ItTfrAccrualComputeDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::ItTfrAccrualComputeDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Post the TFR of each employee in the approved payroll run of `year` and `month`: the quota is the TFR base
      # divided by 13.5 (art. 2120 c. 2 c.c.), less the 0.50% contribution of art. 3 L. 297/1982 on the base of the
      # employee's INPS IVS contribution. The TFR base is the pay of the period (`retribuzione`), the tredicesima, the
      # quattordicesima and the benefit in kind; other payment types count only when listed in `includePaymentTypes`,
      # because art. 2120 c. 3 counts a payment only when it is not occasional and the collective agreement may say
      # otherwise (tips and the TFR paid out are refused). `destination` is the employee option `itTfrDestinazione`:
      # `azienda` (default, kept in the company), `fondo-tesoreria` or `previdenza-complementare`. The journal
      # transaction (`documentType` `it_tfr_accrual`, `documentId` YYYY-MM) is dated the last day of the month: debit
      # `expenseAccountCode` (B9 c) with the whole accrual, credit `fundAccountCode` (liability C) with the TFR kept in
      # the company and `payableAccountCode` (D14) with the TFR due to the Fondo di Tesoreria or a pension fund (OIC 31
      # §§ 60-76). 422 when there is nothing to accrue or an account the accrual needs is missing; 409 when the
      # accounting period is locked and when the month is already posted and not reversed (reverse it with
      # `ledger/journal/transactions/reverse`).
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::ItTfrAccrualPostDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::ItTfrAccrualPostDeclarationsResponse]
      def it_tfr_accrual_post(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/it/tfr/accrual/post",
          body: Nordlet::Declarations::Types::ItTfrAccrualPostDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::ItTfrAccrualPostDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Compute the revaluation at 31 December of `year` of the TFR kept in the company (art. 2120 c. 5 c.c.): each
      # `funds` amount is the TFR of the employee at 31 December of the previous year, without the quota of `year`, as
      # the company keeps it; the rate is 1.5% plus 75% of the increase of the ISTAT FOI index of December
      # (`foiDecember`) against the previous December (`foiPreviousDecember`), not rounded, and a fall of the index adds
      # nothing. The 17% substitute tax (art. 11 c. 3 D.Lgs. 47/2000) is taken from the revaluation and paid with F24
      # code 1713 by 16 February; `accontoNextYear` is the acconto of the next year (code 1712, 16 December) at 17% of
      # 90% of the revaluation. An employee who left in or before `year` is left out with a warning, because art. 2120
      # c. 6 revalues to the month of termination.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::ItTfrRevaluationComputeDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::ItTfrRevaluationComputeDeclarationsResponse]
      def it_tfr_revaluation_compute(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/it/tfr/revaluation/compute",
          body: Nordlet::Declarations::Types::ItTfrRevaluationComputeDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::ItTfrRevaluationComputeDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Post the revaluation at 31 December of `year` of the TFR kept in the company (art. 2120 c. 5 c.c.): each `funds`
      # amount is the TFR of the employee at 31 December of the previous year, without the quota of `year`, as the
      # company keeps it; the rate is 1.5% plus 75% of the increase of the ISTAT FOI index of December (`foiDecember`)
      # against the previous December (`foiPreviousDecember`), not rounded, and a fall of the index adds nothing. The
      # 17% substitute tax (art. 11 c. 3 D.Lgs. 47/2000) is taken from the revaluation and paid with F24 code 1713 by 16
      # February; `accontoNextYear` is the acconto of the next year (code 1712, 16 December) at 17% of 90% of the
      # revaluation. An employee who left in or before `year` is left out with a warning, because art. 2120 c. 6
      # revalues to the month of termination. The journal transaction (`documentType` `it_tfr_revaluation`, `documentId`
      # the year) is dated 31 December: debit `expenseAccountCode` (B9 c) with the revaluation, credit `fundAccountCode`
      # (liability C) with the revaluation less the tax and `taxAccountCode` with the tax. 422 when there is nothing to
      # revalue; 409 when the accounting period is locked and when the year is already posted and not reversed (reverse
      # it with `ledger/journal/transactions/reverse`).
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::ItTfrRevaluationPostDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::ItTfrRevaluationPostDeclarationsResponse]
      def it_tfr_revaluation_post(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/it/tfr/revaluation/post",
          body: Nordlet::Declarations::Types::ItTfrRevaluationPostDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::ItTfrRevaluationPostDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Compute the INAIL autoliquidazione premium of the employees' policy (polizza dipendenti) due by 16 February of
      # `year` + 1: the regolazione of `year` on the wages paid in `year` and the rata of `year` + 1. The wages are the
      # INAIL bases of the approved Italian payroll runs paid in `year` (DPR 1124/1965 art. 28: the wages actually
      # paid), rounded to the euro; a run without the INAIL component counts the base of its INPS IVS contribution, with
      # a warning. Each entry of `positions` is a PAT and voce of the INAIL basi di calcolo with its `tassoRegolazione`
      # and `tassoRata` (the tasso applicato, per mille), the reduction of the basi di calcolo in percent of the premium
      # (`riduzioneRegolazione`, `riduzioneRata`), the partly exempt wages (`quoteEsenti`), a lower presumed wage for
      # the rata communicated to INAIL (`retribuzioniRata`) and the employees it covers (`employeeIds`, required when
      # there is more than one position). premium = wages x tasso / 1000, less the reduction, plus the 1% addizionale ex
      # ANMIL; the regolazione subtracts `rataAnticipata`, the rata requested for `year` in the basi di calcolo;
      # intermediate amounts have five decimals and the total is rounded to the cent (INAIL guide to the
      # autoliquidazione 2025/2026). With `rateazione` the total is paid in four instalments of 25% on 16 February, 16
      # May, 20 August and 16 November (moved to the next working day), the last three with the interest coefficients
      # INAIL publishes each January (recorded for 2026 only). With `codiceDitta`, `codiceDittaControlCode` and
      # `sedeInail` the response carries the F24 INAIL row: numero di riferimento 90 followed by `year` + 1, causale P.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::ItInailAutoliquidazioneComputeDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::ItInailAutoliquidazioneComputeDeclarationsResponse]
      def it_inail_autoliquidazione_compute(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/it/inail/autoliquidazione/compute",
          body: Nordlet::Declarations::Types::ItInailAutoliquidazioneComputeDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::ItInailAutoliquidazioneComputeDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Build the F24 telematic file (Agenzia delle Entrate specification for taxpayers, records A, M, V and Z) that
      # pays instalment `instalment` (1 for the single payment) of the INAIL autoliquidazione premium of the employees'
      # policy (polizza dipendenti) due by 16 February of `year` + 1: the regolazione of `year` on the wages paid in
      # `year` and the rata of `year` + 1. The wages are the INAIL bases of the approved Italian payroll runs paid in
      # `year` (DPR 1124/1965 art. 28: the wages actually paid), rounded to the euro; a run without the INAIL component
      # counts the base of its INPS IVS contribution, with a warning. Each entry of `positions` is a PAT and voce of the
      # INAIL basi di calcolo with its `tassoRegolazione` and `tassoRata` (the tasso applicato, per mille), the
      # reduction of the basi di calcolo in percent of the premium (`riduzioneRegolazione`, `riduzioneRata`), the partly
      # exempt wages (`quoteEsenti`), a lower presumed wage for the rata communicated to INAIL (`retribuzioniRata`) and
      # the employees it covers (`employeeIds`, required when there is more than one position). premium = wages x tasso
      # / 1000, less the reduction, plus the 1% addizionale ex ANMIL; the regolazione subtracts `rataAnticipata`, the
      # rata requested for `year` in the basi di calcolo; intermediate amounts have five decimals and the total is
      # rounded to the cent (INAIL guide to the autoliquidazione 2025/2026). With `rateazione` the total is paid in four
      # instalments of 25% on 16 February, 16 May, 20 August and 16 November (moved to the next working day), the last
      # three with the interest coefficients INAIL publishes each January (recorded for 2026 only). With `codiceDitta`,
      # `codiceDittaControlCode` and `sedeInail` the response carries the F24 INAIL row: numero di riferimento 90
      # followed by `year` + 1, causale P. The file carries the INAIL row only, dated the instalment's due date; the
      # debit account is given when the file is authenticated unless the company has exactly one active EUR account with
      # an Italian IBAN. 422 without `codiceDitta`, when nothing is due (a credit is compensated in another F24) and for
      # an instalment whose interest coefficients are not recorded.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::ItInailAutoliquidazioneF24DeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::ItInailAutoliquidazioneF24DeclarationsResponse]
      def it_inail_autoliquidazione_f24(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/it/inail/autoliquidazione/f24",
          body: Nordlet::Declarations::Types::ItInailAutoliquidazioneF24DeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::ItInailAutoliquidazioneF24DeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Upload the SAF-T file to i.SAF-T over the iSAFTUploaderService web service and start its processing. The file,
      # the case reference and the status are kept as a declaration submission (submissionId), whose outcome Nordlet
      # then checks with i.SAF-T. The submission itself is confirmed separately, because after confirmation the file can
      # no longer be corrected. A range and data type already sent is sent again only with amend: true.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::LtSaftSendDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::LtSaftSendDeclarationsResponse]
      def lt_saft_send(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/lt/saft/send",
          body: Nordlet::Declarations::Types::LtSaftSendDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::LtSaftSendDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Render the Sodra 1-SD or 2-SD notice for the contracts starting or ending in the range as an .ffdata document
      # for EDAS.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::LtSdFfdataDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::LtSdFfdataDeclarationsResponse]
      def lt_sd_ffdata(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/lt/sd/ffdata",
          body: Nordlet::Declarations::Types::LtSdFfdataDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::LtSdFfdataDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Render the annual corporate income tax return PLN204 as an .ffdata document, including the PLN204S and PLN204Z
      # annexes, from the ledger and the tax adjustments recorded for that year.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::LtPln204FfdataDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::LtPln204FfdataDeclarationsResponse]
      def lt_pln204ffdata(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/lt/pln204/ffdata",
          body: Nordlet::Declarations::Types::LtPln204FfdataDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::LtPln204FfdataDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Build the notice of employees (Ziņas par darba ņēmējiem, VID EDS document DokZDNv3) for an employment contract,
      # for upload in EDS: the start of work with ziņu kods 11 and the employee's profession code (`lvProfesijasKods`),
      # or the end of the contract with `endCode`, the ziņu kods 21 to 26 of annex 1 of MK noteikumi Nr. 827. Answers
      # 422 when the start has no profession code, the end has no `endCode`, the contract has no end date or the
      # employee's personal code is not a Latvian personas kods.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::LvEmployeeNoticeGenerateDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::LvEmployeeNoticeGenerateDeclarationsResponse]
      def lv_employee_notice_generate(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/lv/employee-notice/generate",
          body: Nordlet::Declarations::Types::LvEmployeeNoticeGenerateDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::LvEmployeeNoticeGenerateDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # The boxes of the FS7 Payer's Annual Reconciliation Statement of a year (A1 to A4, the share options question,
      # B1, C1 to C4, D1 to D4, E1, E2 and F2) from the approved payroll runs, equal to the totals of the FS3 lodgement
      # file of the `mt-annual-payroll-statements` deadline, with a PDF working copy that lists them. The Malta Tax and
      # Customs Administration publishes no file for the FS7: a payer with fewer than 10 FS3s files the barcoded FS7 it
      # issues, and the others key the figures into its FS7 web form or e-filing spreadsheet, so the figures are
      # transcribed. `leftToPayer` names what Nordlet does not hold: the principal's name, position and signature, the
      # Jobsplus number, the childcare question, tax arrears (PCU2(A)) and the payments of section F with F1 and F3.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::MtFs7GenerateDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::MtFs7GenerateDeclarationsResponse]
      def mt_fs7generate(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/mt/fs7/generate",
          body: Nordlet::Declarations::Types::MtFs7GenerateDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::MtFs7GenerateDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Compute the company income tax return and self-assessment of a year of assessment from the ledger and the
      # recorded tax adjustments: the accounting profit before tax, the add-backs and deductions, the approved
      # donations, capital allowances and losses carried forward, the chargeable income, the 35 % charge, the relief
      # against the tax and the allocation of the distributable profit to the five tax accounts. The Malta Tax and
      # Customs Administration issues the return as a personalised spreadsheet to the registered tax practitioner and
      # publishes no layout, so the XML is a working file and the figures are keyed into that spreadsheet.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::MtCompanyTaxGenerateDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::MtCompanyTaxGenerateDeclarationsResponse]
      def mt_company_tax_generate(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/mt/company-tax/generate",
          body: Nordlet::Declarations::Types::MtCompanyTaxGenerateDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::MtCompanyTaxGenerateDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Build the annual return of a year: the company number, registered office and made-up-to date, the share capital,
      # the register of members, the directors and the company secretary and the accounts summary, as the figures the
      # Malta Business Registry asks for on its own screens, plus the printed Annual Return Form of the Seventh Schedule
      # filled in as a PDF for signing.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::MtAnnualReturnGenerateDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::MtAnnualReturnGenerateDeclarationsResponse]
      def mt_annual_return_generate(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/mt/annual-return/generate",
          body: Nordlet::Declarations::Types::MtAnnualReturnGenerateDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::MtAnnualReturnGenerateDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Generate JPK_FA(4), the on-demand structure with every sales invoice issued in a period, its VAT bases per rate
      # and one row per invoice line. Filed only when the tax office asks for it.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::PlJpkFaGenerateDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::PlJpkFaGenerateDeclarationsResponse]
      def pl_jpk_fa_generate(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/pl/jpk-fa/generate",
          body: Nordlet::Declarations::Types::PlJpkFaGenerateDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::PlJpkFaGenerateDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Generate JPK_KR(1), the on-demand structure with the chart of accounts and its opening balances and turnover,
      # the journal and the double entries behind it. Filed only when the tax office asks for it.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::PlJpkKrGenerateDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::PlJpkKrGenerateDeclarationsResponse]
      def pl_jpk_kr_generate(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/pl/jpk-kr/generate",
          body: Nordlet::Declarations::Types::PlJpkKrGenerateDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::PlJpkKrGenerateDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Generate JPK_MAG(2), the on-demand structure with the warehouse documents of one warehouse: goods received from
      # outside (PZ) or internally (PW) and issued to a customer (WZ) or internally (RW). Filed only when the tax office
      # asks for it.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::PlJpkMagGenerateDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::PlJpkMagGenerateDeclarationsResponse]
      def pl_jpk_mag_generate(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/pl/jpk-mag/generate",
          body: Nordlet::Declarations::Types::PlJpkMagGenerateDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::PlJpkMagGenerateDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Generate PIT-11(29) for every person on the payroll of one year: the pay, the deductible costs, the advance
      # withheld and the social and health contributions taken off it. One document per person, because that is how the
      # form is filed, addressed to the tax office of the place of residence of that person (employee field
      # plKodUrzedu); a person without that code is refused with 422.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::PlPit11GenerateDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::PlPit11GenerateDeclarationsResponse]
      def pl_pit11generate(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/pl/pit-11/generate",
          body: Nordlet::Declarations::Types::PlPit11GenerateDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::PlPit11GenerateDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Generate CIT-8(34), the annual corporate income tax return, from the ledger of the year and the recorded tax
      # adjustments. The tax office code and the small-taxpayer setting come from the e-Deklaracje compliance settings,
      # the seat address from the JPK gateway settings. Names the annexes the figures would need, which are not
      # produced. Answers 422 for a tax year that starts before 2025-01-01, which the CIT-8(34) schema does not accept.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::PlCit8GenerateDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::PlCit8GenerateDeclarationsResponse]
      def pl_cit8generate(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/pl/cit-8/generate",
          body: Nordlet::Declarations::Types::PlCit8GenerateDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::PlCit8GenerateDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Compute the monthly ZUS DRA settlement from the payroll run of one month: the pension, disability, sickness,
      # accident and health insurance contributions and the Labour Fund, Solidarity Fund and guaranteed benefits fund
      # charges, each split between the insured person and the payer. The amounts are carried into Płatnik or ePłatnik
      # by hand.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::PlZusDraComputeDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::PlZusDraComputeDeclarationsResponse]
      def pl_zus_dra_compute(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/pl/zus-dra/compute",
          body: Nordlet::Declarations::Types::PlZusDraComputeDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::PlZusDraComputeDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Build the KEDU file for one month: the ZUS DRA settlement and one ZUS RCA report per person on the payroll, in
      # the schema kedu_5_4 that Płatnik and ePłatnik import. The payer REGON, short name and declaration deadline code
      # come from the ZUS compliance settings; the insurance title code and working time of each person from the
      # employee record.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::PlZusDraKeduDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::PlZusDraKeduDeclarationsResponse]
      def pl_zus_dra_kedu(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/pl/zus-dra/kedu",
          body: Nordlet::Declarations::Types::PlZusDraKeduDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::PlZusDraKeduDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Fill the published ZUS DRA form for one month and return it as a PDF. The amounts, the payer identity and the
      # deadline code are the same ones the KEDU file carries; blocks the payroll does not hold (paid benefits, bridging
      # pensions, income declaration of a self-paying person) stay empty.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::PlZusDraPdfDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::PlZusDraPdfDeclarationsResponse]
      def pl_zus_dra_pdf(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/pl/zus-dra/pdf",
          body: Nordlet::Declarations::Types::PlZusDraPdfDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::PlZusDraPdfDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Build the RO e-Transport declaration for an issued waybill: goods with their tariff codes and masses, the
      # commercial partner, the route and the vehicle. The XML follows the ANAF eTransport v2 schema and is kept as a
      # file on the waybill. Anything listed in blockers has to be filled in before /etransport/send will accept it.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::RoEtransportBuildDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::RoEtransportBuildDeclarationsResponse]
      def ro_etransport_build(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/ro/etransport/build",
          body: Nordlet::Declarations::Types::RoEtransportBuildDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::RoEtransportBuildDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Hand the RO e-Transport declaration for an issued waybill to ANAF under the SPV OAuth token in compliance
      # settings, and return the upload index the UIT is read back with. Answers 422 while any field the ANAF validator
      # requires is still missing.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::RoEtransportSubmitDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::RoEtransportSubmitDeclarationsResponse]
      def ro_etransport_submit(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/ro/etransport/submit",
          body: Nordlet::Declarations::Types::RoEtransportSubmitDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::RoEtransportSubmitDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Read the outcome of an e-Transport declaration from ANAF by its upload index, under the SPV OAuth token in
      # compliance settings. Returns the UIT code once the declaration validates.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::RoEtransportStatusDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::RoEtransportStatusDeclarationsResponse]
      def ro_etransport_status(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/ro/etransport/status",
          body: Nordlet::Declarations::Types::RoEtransportStatusDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::RoEtransportStatusDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Build the annual wage declaration (Lohndeklaration) to the AHV-IV-FAK from the approved payroll runs of the year
      # as the CSV that AHVeasy imports under Lohndeklaration → CSV-Import der Lohndaten: one row per employee with the
      # 18 columns of the AHVeasy template, the AHV-liable wage and the ALV wage.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::LiLohndeklarationGenerateDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::LiLohndeklarationGenerateDeclarationsResponse]
      def li_lohndeklaration_generate(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/li/lohndeklaration/generate",
          body: Nordlet::Declarations::Types::LiLohndeklarationGenerateDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::LiLohndeklarationGenerateDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Build the annual wage list (Lohnliste) of a Liechtenstein employer from the approved payroll runs of the year as
      # the XLSX file the tax administration's eLohnausweis / eLohnlisten application imports: one row per employee with
      # PEID, name, birth date, address, gross wage, wage tax withheld and the settlement period.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::LiLohnlistenGenerateDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::LiLohnlistenGenerateDeclarationsResponse]
      def li_lohnlisten_generate(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/li/lohnlisten/generate",
          body: Nordlet::Declarations::Types::LiLohnlistenGenerateDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::LiLohnlistenGenerateDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Starts connecting the company to HMRC's VAT (MTD) API: returns the HMRC sign-in address the user opens in the
      # browser to grant Nordlet the `read:vat` and `write:vat` scopes. HMRC sends the browser back to Nordlet's
      # registered address with `code` and `state`, which are passed to `declarations/gb/hmrc/connect`. Answers 503 when
      # Nordlet's HMRC application is not set up.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::GbHmrcAuthorizeURLGetDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::GbHmrcAuthorizeURLGetDeclarationsResponse]
      def gb_hmrc_authorize_url_get(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/gb/hmrc/authorize-url/get",
          body: Nordlet::Declarations::Types::GbHmrcAuthorizeURLGetDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::GbHmrcAuthorizeURLGetDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Finishes connecting the company to HMRC: trades the `code` HMRC returned for the company's tokens and stores
      # them in the `gb-hmrc-vat` settings. `state` must be the one of the sign-in address from
      # `declarations/gb/hmrc/authorize-url/get`, else 422. HMRC lets the connection last 18 months; Nordlet renews the
      # 4-hour access token itself.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::GbHmrcConnectDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::GbHmrcConnectDeclarationsResponse]
      def gb_hmrc_connect(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/gb/hmrc/connect",
          body: Nordlet::Declarations::Types::GbHmrcConnectDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::GbHmrcConnectDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Computes UK Corporation Tax for an accounting period of at most 12 months from its taxable total profits: the
      # small profits rate when the augmented profits (taxable total profits plus `exemptDistributions`) do not exceed
      # the lower limit, the main rate less marginal relief between the limits, the main rate above the upper limit. The
      # limits are reduced by days for a period shorter than 12 months and divided by one plus `associatedCompanies`
      # (those that carried on a trade or business in the period). A period that straddles 1 April of a year whose
      # limits differ is split into parts by financial year. A `closeInvestmentHolding` company pays the main rate.
      # Financial years 2022 to 2026 are known; another answers 422.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::GbCorporationTaxComputeDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::GbCorporationTaxComputeDeclarationsResponse]
      def gb_corporation_tax_compute(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/gb/corporation-tax/compute",
          body: Nordlet::Declarations::Types::GbCorporationTaxComputeDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::GbCorporationTaxComputeDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # The facts of one accounting period that the Company Tax Return (CT600) and its computations need and the ledger
      # does not hold: the company type (box 4), the associated companies, the small companies regime and the section
      # 477 audit exemption of the accounts, the tax adjustments to the profit per the accounts, the capital allowances
      # and balancing charges, the trading losses brought forward, the chargeable gains, the qualifying donations, the
      # tax already paid, the declarant and the senior statutory auditor who signed the auditor’s report. The annual
      # accounts to Companies House read the small companies regime, the section 477 audit exemption and the senior
      # statutory auditor too. `year` is the fiscal year by the year in which it ends. A key that is absent has not been
      # answered.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::GbReturnFactsGetDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::GbReturnFactsGetDeclarationsResponse]
      def gb_return_facts_get(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/gb/return-facts/get",
          body: Nordlet::Declarations::Types::GbReturnFactsGetDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::GbReturnFactsGetDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Replace the facts of one accounting period for the Company Tax Return. The `gb-ct-return` and
      # `gb-annual-accounts` filings built afterwards read them; a key left out stays unanswered.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::GbReturnFactsSetDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::GbReturnFactsSetDeclarationsResponse]
      def gb_return_facts_set(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/gb/return-facts/set",
          body: Nordlet::Declarations::Types::GbReturnFactsSetDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::GbReturnFactsSetDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Records a benefit or expense of an employee that is not taxed through the payroll, for the P11D of the tax year
      # that starts on 6 April of `taxYear`. `item.type` chooses the P11D section (A `asset-transferred`; B `payment`,
      # `tax-on-notional-payments`; C `vouchers-or-credit-cards`; D `living-accommodation`; E `mileage-allowance`; F
      # `car`; G `vans`; H `loan`; I `medical`; J `relocation`; K `services`; L `asset-available`; M `other-class-1a`,
      # `other-non-class-1a`, `tax-paid-not-deducted`; N `expenses-travel-and-subsistence`, `expenses-entertainment`,
      # `expenses-home-telephone`, `expenses-non-qualifying-relocation`, `expenses-other`). Amounts are the cash
      # equivalents the employer works out; for a cost item the cash equivalent is the cost less the amount made good.
      # The `gb-p11db` filing sends these P11Ds with the P11D(b), whose total benefit adds the items liable to Class 1A.
      # Answers 422 for a rule of HMRC's business rules the item breaks and 409 for a second item of a kind HMRC takes
      # once per employee.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::GbP11DItemsCreateDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::GbP11DItemsCreateDeclarationsResponse]
      def gb_p11d_items_create(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/gb/p11d/items/create",
          body: Nordlet::Declarations::Types::GbP11DItemsCreateDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::GbP11DItemsCreateDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Lists the P11D items of a tax year, optionally of one employee, with their section, cash equivalent and whether
      # they count for Class 1A.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::GbP11DItemsListDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::GbP11DItemsListDeclarationsResponse]
      def gb_p11d_items_list(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/gb/p11d/items/list",
          body: Nordlet::Declarations::Types::GbP11DItemsListDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::GbP11DItemsListDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Deletes a P11D item.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::GbP11DItemsDeleteDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::GbP11DItemsDeleteDeclarationsResponse]
      def gb_p11d_items_delete(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/gb/p11d/items/delete",
          body: Nordlet::Declarations::Types::GbP11DItemsDeleteDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::GbP11DItemsDeleteDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Gives the P45 figures of an employee who has left (`terminationDate` set): the employer PAYE reference, the
      # employee's National Insurance number, name, leaving date, payroll number, gender, date of birth and address,
      # whether Student Loan deductions are to continue, the tax code at the leaving date with the Week 1/Month 1 mark,
      # and the pay and tax of the tax year of the leaving date from the approved payroll runs. With a cumulative code
      # the totals are the last entries of box 7 with the tax week or month of the last payment; with a Week 1/Month 1
      # code they are this employment's pay and tax of box 8. Nordlet does not print the P45 form.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::GbP45GetDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::GbP45GetDeclarationsResponse]
      def gb_p45get(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/gb/p45/get",
          body: Nordlet::Declarations::Types::GbP45GetDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::GbP45GetDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Lists the company's VAT return periods as HMRC holds them: open (`status` O) or fulfilled (F). Without `status`,
      # `from` and `to` are required and at most 366 days apart. `device` carries the facts of the user's browser that
      # HMRC requires.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::GbVatObligationsListDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::GbVatObligationsListDeclarationsResponse]
      def gb_vat_obligations_list(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/gb/vat/obligations/list",
          body: Nordlet::Declarations::Types::GbVatObligationsListDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::GbVatObligationsListDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Reads a VAT return the company submitted to HMRC, by the `periodKey` of its obligation. Answers 404 when HMRC
      # has no return for the period.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::GbVatReturnsGetDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::GbVatReturnsGetDeclarationsResponse]
      def gb_vat_returns_get(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/gb/vat/returns/get",
          body: Nordlet::Declarations::Types::GbVatReturnsGetDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::GbVatReturnsGetDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Lists the company's VAT liabilities HMRC holds whose period ends between `from` (2017-12-01 or later) and `to`
      # (today or earlier), at most 365 days apart.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::GbVatLiabilitiesListDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::GbVatLiabilitiesListDeclarationsResponse]
      def gb_vat_liabilities_list(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/gb/vat/liabilities/list",
          body: Nordlet::Declarations::Types::GbVatLiabilitiesListDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::GbVatLiabilitiesListDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Lists the VAT payments HMRC received from the company between `from` (2017-12-01 or later) and `to` (today or
      # earlier), at most 365 days apart.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::GbVatPaymentsListDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::GbVatPaymentsListDeclarationsResponse]
      def gb_vat_payments_list(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/gb/vat/payments/list",
          body: Nordlet::Declarations::Types::GbVatPaymentsListDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::GbVatPaymentsListDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Returns the penalties HMRC applied to the company's VAT account in the last 24 months as HMRC answers them:
      # `totalisations`, `lateSubmissionPenalty` and `latePaymentPenalty`.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::GbVatPenaltiesGetDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Hash[String, Object]]
      def gb_vat_penalties_get(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/gb/vat/penalties/get",
          body: Nordlet::Declarations::Types::GbVatPenaltiesGetDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        return if code.between?(200, 299)

        error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
        raise error_class.new(response.body, code: code)
      end

      # The Form 941 figures of a quarter from the approved US payroll runs whose pay date (the period end without one)
      # falls in it: line 1 the employees paid for the pay period that includes the 12th of the quarter's last month,
      # line 2 the wages, line 3 the federal income tax withheld, lines 5a, 5c and 5d the social security, Medicare and
      # Additional Medicare wages with their tax at 12.4%, 2.9% and 0.9%, line 7 the fractions of cents between those
      # and the amounts withheld and owed, lines 10 and 12, and line 16 the liability of each month by pay date with the
      # liability of each pay date for Schedule B. `deposits` (the deposits made for the quarter) fills line 13 and line
      # 14 or 15. Lines 5b, 5f, 8, 9 and 11 are not filled. Answers 422 for a company outside the US.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::Us941GetDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::Us941GetDeclarationsResponse]
      def us941get(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/us/941/get",
          body: Nordlet::Declarations::Types::Us941GetDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::Us941GetDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # The Form 940 figures of a year from the approved US payroll runs paid in it: line 1a the state of the employees
      # paid (the `usWorkState` employee option) or line 1b when there are several, line 3 the payments to employees,
      # line 5 the part of each employee's payments above $7,000, line 7 the taxable FUTA wages, line 8 at 0.6%, line
      # 12, and Part 5 with the liability of each quarter when line 12 is more than $500. Exempt payments (line 4), the
      # state unemployment tax adjustments (lines 9 and 10) and the credit reduction of Schedule A (line 11) are not
      # filled. Answers 422 for a company outside the US.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::Us940GetDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::Us940GetDeclarationsResponse]
      def us940get(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/us/940/get",
          body: Nordlet::Declarations::Types::Us940GetDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::Us940GetDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # The Forms W-2 of a year, one per employee paid in an approved US payroll run of the year, and the Form W-3
      # totals: box a the employee's `personalCode` (the social security number), box e the name, boxes 1 to 6 the
      # wages, the federal income tax, the social security wages and tax and the Medicare wages and tax (with the
      # Additional Medicare Tax), and boxes 15 to 17 for Delaware with the company's `deWithholdingAccount`; W-3 box c
      # the number of forms and box e the company's `ein`. Answers 422 for a company outside the US.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::UsW2ListDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::UsW2ListDeclarationsResponse]
      def us_w2list(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/us/w2/list",
          body: Nordlet::Declarations::Types::UsW2ListDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::UsW2ListDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # The federal income tax return of the fiscal year that ends in `year`, chosen by the legal form: Form 1120 for a
      # corporation, Form 1120-S for an S corporation, Form 1065 for a partnership, and for an LLC the return of the
      # filing option `usLlcTaxReturn`. `page1` gives the income and deduction lines filled from the statement rows of
      # the form (`ledger/statement-rows/list` with `scheme`) and the total lines computed as the form says (Form 1120
      # lines 1c, 3, 11, 27 and 28; Form 1120-S lines 1c, 3, 6, 21 and 22; Form 1065 lines 1c, 3, 8, 16c, 22 and 23);
      # line 1b is the debit balance of the returns and allowances accounts. `scheduleL` gives each Schedule L line at
      # the beginning and end of the year, `otherLines` the Schedule K and M-1 lines. Answers 422 for a company outside
      # the US, a sole proprietorship, and an LLC without `usLlcTaxReturn`.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::UsIncomeTaxReturnGetDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::UsIncomeTaxReturnGetDeclarationsResponse]
      def us_income_tax_return_get(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/us/income-tax-return/get",
          body: Nordlet::Declarations::Types::UsIncomeTaxReturnGetDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::UsIncomeTaxReturnGetDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # The Forms 1099-NEC of a calendar year: one per partner marked with `identifiers.nonemployeeCompensation` = `yes`
      # whose payments in the year reach the threshold (2026: $2,000), box 1 the payments on its registered purchase
      # invoices less those on its credit notes, by payment date, in the company currency at the invoice rate, without
      # settlements by credit note or advance. A partner whose Form W-9 tax classification is a C or S corporation
      # (`c-corporation`, `s-corporation`, `llc-c`, `llc-s`) is listed in `excluded`. The recipient name type is `I` for
      # a partner of type `person` and `B` otherwise. Answers 422 for a company outside the US and for a year whose
      # threshold Nordlet does not have.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::Us1099NecListDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::Us1099NecListDeclarationsResponse]
      def us1099nec_list(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/us/1099-nec/list",
          body: Nordlet::Declarations::Types::Us1099NecListDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::Us1099NecListDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # The Delaware withholding of a month (YYYY-MM), a quarter (YYYY-Qn) or a year (YYYY) from the approved US payroll
      # runs paid in it: the employees with Delaware income tax withheld, their wages and the tax withheld, and
      # `wthTax`, the boxes of Form WTH-TAX (taxpayer ID `deWithholdingAccount`, the tax period, line 1 the tax
      # withheld, line 2 the amount remitted, here equal to line 1). Answers 422 for a company outside the US.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::UsDeWithholdingGetDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::UsDeWithholdingGetDeclarationsResponse]
      def us_de_withholding_get(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/us/de/withholding/get",
          body: Nordlet::Declarations::Types::UsDeWithholdingGetDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::UsDeWithholdingGetDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # The lines of the Delaware annual reconciliation, Form WTH-REC, of a year from the approved US payroll runs paid
      # in it: line 1 the Delaware wages, line 2 the number of Forms W-2, line 3 the Delaware income tax withheld, and
      # the withholding worksheet of tax withheld by month of the pay date. `taxPaid` is the tax paid to the Division of
      # Revenue in each month, January to December; with it the response fills the tax paid column, line 4, line 5a
      # (overpayment), line 5b (balance due) and line 6 (total remittance), without it those are null. Answers 422 for a
      # company outside the US.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::UsDeWithholdingReconciliationGetDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::UsDeWithholdingReconciliationGetDeclarationsResponse]
      def us_de_withholding_reconciliation_get(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/us/de/withholding-reconciliation/get",
          body: Nordlet::Declarations::Types::UsDeWithholdingReconciliationGetDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::UsDeWithholdingReconciliationGetDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # The Delaware unemployment insurance figures of a quarter from the approved US payroll runs paid in it, for the
      # employees charged Delaware unemployment insurance: the total wages, the wages above each employee's yearly wage
      # base, the taxable wages, the contributions, and each employee with the social security number (`personalCode`)
      # and the wages of the quarter. `uc8` gives the lines of Form UC-8: line 1 the covered workers of each month in a
      # payroll period that includes the 12th, lines 2 to 4 the gross covered, excess and taxable wages, line 5 the
      # taxable wages multiplied by the rate of the runs, line 7 line 5 less line 6 and line 10 lines 7, 8 and 9; lines
      # 6 (approved credit), 8 (interest) and 9 (penalty) are `approvedCredit`, `interest` and `penalty` when given,
      # otherwise null and counted as zero. `uc8a` gives Form UC-8A in pages of 30 rows (social security number, first
      # initial, last name, gross covered wages; Nordlet keeps no middle initial) with line 31 of each page, line 32 the
      # total of the pages after the first and line 33 the grand total. Answers 422 for a company outside the US.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::UsDeUnemploymentGetDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::UsDeUnemploymentGetDeclarationsResponse]
      def us_de_unemployment_get(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/us/de/unemployment/get",
          body: Nordlet::Declarations::Types::UsDeUnemploymentGetDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::UsDeUnemploymentGetDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # The Delaware gross receipts tax of a month (YYYY-MM) or a quarter (YYYY-Qn) for one business activity of the
      # company's license: the net amounts of the sale invoices issued in the period (credit notes subtracted, advance
      # invoices left out because the final invoice carries the sale, amounts in another currency at the rate stored on
      # the invoice), less `excludedReceipts` (receipts from outside Delaware and from related entities, which the
      # caller states), less the monthly or quarterly deduction of the activity, at the rate of the activity in 30 Del.
      # C. chapters 23, 25, 27 and 29. An invoice in another currency without a stored rate is left out with a warning.
      # Answers 422 for a company outside the US.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::UsDeGrossReceiptsGetDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::UsDeGrossReceiptsGetDeclarationsResponse]
      def us_de_gross_receipts_get(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/us/de/gross-receipts/get",
          body: Nordlet::Declarations::Types::UsDeGrossReceiptsGetDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::UsDeGrossReceiptsGetDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # The sales of a US company per state between two issue dates, to see where its sales may oblige it to collect a
      # state's sales tax: the number and net amount of the issued sale invoices and credit notes (subtracted) by the
      # state of the document's `deliveryAddress`, else of the customer's address (`subdivision`), the sales delivered
      # in the US without a state, and the sales delivered outside the US. Advance invoices are left out because the
      # final invoice carries the sale; amounts in another currency are at the rate stored on the invoice, and an
      # invoice without one is left out with a warning. Answers 422 for a company outside the US.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::UsStateSalesGetDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::UsStateSalesGetDeclarationsResponse]
      def us_state_sales_get(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/us/state-sales/get",
          body: Nordlet::Declarations::Types::UsStateSalesGetDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::UsStateSalesGetDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # The sales tax a US company charged between two issue dates, per state (`salesTaxJurisdiction` of the document),
      # for its state sales tax returns: the number of issued invoices and credit notes (subtracted) with sales tax,
      # their net amount split into `taxableSales` and `exemptSales` (documents charged no sales tax under the
      # customer's certificate of exemption, `salesTaxExemptionId`), and their sales tax, which `sales/invoices/issue`
      # credited to the sales tax payable account. Amounts in another currency are at the rate stored on the document,
      # and a document without one is left out with a warning. Answers 422 for a company outside the US.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::UsSalesTaxGetDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::UsSalesTaxGetDeclarationsResponse]
      def us_sales_tax_get(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/us/sales-tax/get",
          body: Nordlet::Declarations::Types::UsSalesTaxGetDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::UsSalesTaxGetDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # The Delaware franchise tax of a domestic corporation for its annual franchise tax report, by 8 Del. C. § 503:
      # the authorized shares method on the total of `authorizedShares`, and, when `issuedShares` and `totalGrossAssets`
      # (the total assets of Form 1120 Schedule L) are given, the assumed par value capital method, where a share class
      # without `parValue` has no par value; `tax` is the lesser of the two (at least $175 and $400, at most $200,000),
      # or $250,000 for a Large Corporate Filer. `annualReportFee` is the filing fee of a non-exempt domestic
      # corporation, paid with the report. Answers 422 for a company outside the US.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::UsDeFranchiseTaxComputeDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::UsDeFranchiseTaxComputeDeclarationsResponse]
      def us_de_franchise_tax_compute(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/us/de/franchise-tax/compute",
          body: Nordlet::Declarations::Types::UsDeFranchiseTaxComputeDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::UsDeFranchiseTaxComputeDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # The hours worked in each workweek that touches the period, per employee of a US company (or the one
      # `employeeId`), for the overtime and records of the Fair Labor Standards Act: the workweek starts on the
      # employee's `usWorkweekStart` day and runs 7 days; the hours are those entered on the work and business-trip days
      # of the timesheets; `overtimeHours` are the hours above 40 in the workweek, 0 for an employee whose
      # `usFlsaExempt` is yes. An employee without `usWorkweekStart` is left out with a warning. Overtime pay is entered
      # on the payroll run as an addition of payment type `overtime-pay` with its hours. Answers 422 for a company
      # outside the US.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::UsWorkweeksListDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::UsWorkweeksListDeclarationsResponse]
      def us_workweeks_list(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/us/workweeks/list",
          body: Nordlet::Declarations::Types::UsWorkweeksListDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::UsWorkweeksListDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # The payroll and time records that 29 CFR 516.2(a) requires for each employee of a US company (or the one
      # `employeeId`) over the period: name and `code`, home address with zip code, date of birth when the employee is
      # under 19 on `from`, `usSex`, the occupation (the position of a contract of the period), the day and time the
      # workweek begins (`usWorkweekStart`, `usWorkweekStartTime`), the hours of each workday and workweek with the
      # regular hourly rate of a workweek with overtime and the straight-time earnings of the workweek (hourly
      # contracts), and for each approved payroll run that overlaps the period the basis of pay, the regular pay, the
      # overtime pay and hours, the straight-time earnings and the overtime premium (the overtime pay less the overtime
      # hours at the hourly rate), the additions and deductions, the total wages, the pay date and the pay period.
      # Figures that need an hourly contract are null without one, with a warning; missing employee data is listed in
      # `warnings`. Answers 422 for a company outside the US.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::UsFlsaRecordsListDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::UsFlsaRecordsListDeclarationsResponse]
      def us_flsa_records_list(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/us/flsa-records/list",
          body: Nordlet::Declarations::Types::UsFlsaRecordsListDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::UsFlsaRecordsListDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Lists the filing systems the company can configure: those of the company country (or of `country` when given),
      # the EU-wide systems and the cross-border e-invoicing systems `it_sdi`, `pl_ksef` and `ro_efactura`. Each row
      # carries the stored values, with a secret or certificate field shown as `__secret_set__` and the fields taken
      # from the company profile filled from it. Each field carries its `label` in the language of `Accept-Language`
      # (English otherwise) when Nordlet has one, and a `select` field its allowed values in `options`. Set the values
      # with `declarations/configs/update` {system, config: {key: value}}.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::ConfigsListDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::ConfigsListDeclarationsResponse]
      def configs_list(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/configs/list",
          body: Nordlet::Declarations::Types::ConfigsListDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::ConfigsListDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Stores the settings of one filing system for the company, merging the given fields into the stored ones. A
      # secret or certificate value is encrypted before it is stored, an empty string clears a field, and
      # `__secret_set__` leaves a stored secret unchanged. Answers 422 for an unknown system.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::ConfigsUpdateDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::ConfigsUpdateDeclarationsResponse]
      def configs_update(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/configs/update",
          body: Nordlet::Declarations::Types::ConfigsUpdateDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::ConfigsUpdateDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Stores a PEM certificate, a PEM private key or a PKCS#12 bundle (base64 in `content`, opened with `passphrase`
      # when it needs one) in the settings of the filing system and replaces the earlier upload of the same kind; for a
      # PEM certificate the fingerprint, subject, issuer and validity dates are recorded. Answers 422 when the system is
      # unknown or does not authenticate with a certificate. Returns the full certificate list of the company.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::CertificatesUploadDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::CertificatesUploadDeclarationsResponse]
      def certificates_upload(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/certificates/upload",
          body: Nordlet::Declarations::Types::CertificatesUploadDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::CertificatesUploadDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Lists the certificates and private keys stored for the filing systems of the company, ordered by system and
      # field, each with its validity facts and health (`ok`, `expiring`, `expired` or `unknown`).
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::CertificatesListDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::CertificatesListDeclarationsResponse]
      def certificates_list(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/certificates/list",
          body: Nordlet::Declarations::Types::CertificatesListDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::CertificatesListDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Removes the certificate or the private key (`fieldKey`) of a filing system from the settings of the company and
      # from the certificate list, and returns the remaining certificates.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::CertificatesDeleteDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::CertificatesDeleteDeclarationsResponse]
      def certificates_delete(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/certificates/delete",
          body: Nordlet::Declarations::Types::CertificatesDeleteDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::CertificatesDeleteDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Lists the filing deadlines Nordlet can file by itself for the country of the company: for each, whether
      # automatic filing is switched on, whether the rule applies to the company profile, whether its filing system is
      # configured, the state of its certificate and whether it would go to the test or the production service.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::AutomationListDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::AutomationListDeclarationsResponse]
      def automation_list(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/automation/list",
          body: Nordlet::Declarations::Types::AutomationListDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::AutomationListDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Switches automatic filing of one deadline on or off for the company and returns the list of
      # `declarations/automation/list`. Answers 422 when the deadline is not one Nordlet files, or when switching on
      # while the filing system is connected to the test service of the administration (unless the company is a
      # sandbox), is not configured, or has no valid certificate.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::AutomationUpdateDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::AutomationUpdateDeclarationsResponse]
      def automation_update(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/automation/update",
          body: Nordlet::Declarations::Types::AutomationUpdateDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::AutomationUpdateDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Sends a submission that is still in status `generated` through its filing system once more, with the stored file
      # or, when none was stored yet, a freshly generated one, and returns the updated submission. Answers 409 when the
      # submission is already submitted, accepted or rejected.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::SubmissionsRetryDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::SubmissionsRetryDeclarationsResponse]
      def submissions_retry(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/submissions/retry",
          body: Nordlet::Declarations::Types::SubmissionsRetryDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::SubmissionsRetryDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Sends a submission whose `confirmationPending` is true once more with the stored file and the token the
      # administration handed back with its warnings (the advis of Erhvervsstyrelsen's Regnskab Indberet, which files
      # the annual report only when it is sent again with that token), and returns the updated submission. Answers 409
      # when the submission is not waiting for a confirmation.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::SubmissionsConfirmDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::SubmissionsConfirmDeclarationsResponse]
      def submissions_confirm(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/submissions/confirm",
          body: Nordlet::Declarations::Types::SubmissionsConfirmDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::SubmissionsConfirmDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Builds the file of a submitted or accepted submission again from the current data, the way it was built for that
      # submission, and compares it with the file that was filed. `needed` is false when the two carry the same data: a
      # correction would file the same return again. `changes` lists what differs, at most 500 entries (`changeCount`
      # counts them all): for an XML file each element or attribute by its path below the root element (`field`), for
      # another text file each line that is only in the filed file or only in the new one (`line`, its line number in
      # that file); `filed` and `current` are the two values, null where the field or line is missing on that side.
      # Dates and times of the moment a file was built (ISO date-times, and the dates of both builds written as
      # YYYY-MM-DD, YYYYMMDD, DD.MM.YYYY or DDMMYYYY) are not counted as differences. A ZIP or PDF file is compared byte
      # by byte and lists no `changes`. Answers 422 for a submission that is not submitted or accepted, whose deadline
      # Nordlet cannot correct, or that has no stored file.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::SubmissionsCorrectionPreviewDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::SubmissionsCorrectionPreviewDeclarationsResponse]
      def submissions_correction_preview(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/submissions/correction-preview",
          body: Nordlet::Declarations::Types::SubmissionsCorrectionPreviewDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::SubmissionsCorrectionPreviewDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Builds the Lithuanian i.SAF register file of a month (`dataType` F both registers, S sale invoices only, P
      # purchase invoices only), stores it and creates a submission in status `generated` for the obligation `lt-isaf`,
      # the only obligation accepted. The XML alone comes from `declarations/lt/isaf/generate`; the submission is moved
      # on with `declarations/submissions/mark`.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::SubmissionsCreateDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::SubmissionsCreateDeclarationsResponse]
      def submissions_create(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/submissions/create",
          body: Nordlet::Declarations::Types::SubmissionsCreateDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::SubmissionsCreateDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Records by hand that a submission was sent, accepted or rejected, with the reference and message of the
      # administration when given. The allowed moves are `generated` to `submitted` and `submitted` to `accepted` or
      # `rejected`; any other move answers 409. A submission without a transport system is marked as sent manually.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::SubmissionsMarkDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::SubmissionsMarkDeclarationsResponse]
      def submissions_mark(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/submissions/mark",
          body: Nordlet::Declarations::Types::SubmissionsMarkDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::SubmissionsMarkDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Lists the declaration submissions of the company, newest first, filterable by `obligation`, `status`,
      # `periodYear` and `periodMonth` and sortable by `createdAt`, `periodYear`, `obligation`, `period` (the year, then
      # the month), `fileName`, `status` and `externalRef`. `canAmend` is true on the newest submitted or accepted send
      # of a period (per document for a deadline filed as one document per person) whose filing can be corrected;
      # `correction` names the fields `calendar/submit` with `amend: true` takes for it.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Declarations::Types::SubmissionsListDeclarationsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Declarations::Types::SubmissionsListDeclarationsResponse]
      def submissions_list(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/declarations/submissions/list",
          body: Nordlet::Declarations::Types::SubmissionsListDeclarationsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Declarations::Types::SubmissionsListDeclarationsResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end
    end
  end
end
