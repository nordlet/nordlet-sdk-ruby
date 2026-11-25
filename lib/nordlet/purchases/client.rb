# frozen_string_literal: true

module Nordlet
  module Purchases
    class Client
      # @param client [Nordlet::Internal::Http::RawClient]
      #
      # @return [void]
      def initialize(client:)
        @client = client
      end

      # Create a draft purchase invoice or credit note (`type`) from a supplier document; it is posted with
      # `purchases/invoices/register`. Lines without a unit price take the item's supplier or purchase price, `currency`
      # defaults to the company's invoice currency, `documentRef` links an uploaded file, and the gross total is the
      # amount owed: it leaves out self-assessed VAT (reverse charge, intra-EU acquisitions and import VAT the buyer
      # declares in its VAT return) and the value of lines whose VAT type is import VAT assessed by customs. `netTotal`,
      # `vatTotal` and `grossTotal` are the totals printed on the document, with the meanings of the response fields: a
      # difference of at most 0.01 from the totals of the lines is put on the line with the largest amount and the
      # printed totals are stored, a larger one is refused with 422 naming both sets of totals. `creditedInvoiceId`
      # (credit notes only) must be an invoice of the same partner, `purchaseOrderId` an order of the same partner that
      # is not draft, submitted or cancelled, and `operationTypeId` an active purchase operation type, each 422
      # otherwise; `agreementId` with `agreementPeriodStart` (both or neither) puts the document in that period of an
      # agreement with the same partner, listed by `agreements/agreements/expected-invoices`, 422 when the agreement is
      # not one with the supplier, has no `billingPeriod` or no period starts on that date; the same `documentNumber`
      # for the same partner is refused with 409; numbers are compared without regard to case or leading zeros of a
      # number (`0885101` is `885101`, `INV-007` is `INV-7`), and spaces, dashes, slashes, dots and underscores count as
      # one separator. `warnings` lists what does not refuse the document but needs a look, each with a `fix` naming the
      # call or field that resolves it: `partner_vat_invalid` (the VAT number of the supplier failed its VIES check),
      # `vat_type_not_valid_on_date`, `vat_type_domestic_for_eu_partner` and `vat_type_intra_eu_for_domestic_partner` as
      # on `sales/invoices/create` (on the document date), and `possible_duplicate` when the supplier already has a
      # document of the same type with the same document date and gross total. `paymentReference` is the reference the
      # supplier asks the payment to carry (an OCR number or an RF creditor reference), used by `bank/payments/export`.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Purchases::Types::InvoicesCreatePurchasesRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Purchases::Types::InvoicesCreatePurchasesResponse]
      def invoices_create(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/purchases/invoices/create",
          body: Nordlet::Purchases::Types::InvoicesCreatePurchasesRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Purchases::Types::InvoicesCreatePurchasesResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Return one purchase invoice or credit note with its lines.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Purchases::Types::InvoicesGetPurchasesRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Purchases::Types::InvoicesGetPurchasesResponse]
      def invoices_get(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/purchases/invoices/get",
          body: Nordlet::Purchases::Types::InvoicesGetPurchasesRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Purchases::Types::InvoicesGetPurchasesResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Change a draft purchase invoice (409 once registered, naming `purchases/invoices/reverse` and credit notes);
      # only the fields sent are changed, and `lines` replace all existing lines with the totals recomputed. `netTotal`,
      # `vatTotal` and `grossTotal` are the printed totals as on `purchases/invoices/create`; sent without `lines`, they
      # are applied to the stored lines. `purchaseOrderId`, `operationTypeId`, `agreementId` and `agreementPeriodStart`
      # are checked as on `purchases/invoices/create` (422); `null` for both takes the invoice out of the agreement. A
      # `documentNumber` already used for the partner is refused with 409, compared as on `purchases/invoices/create`.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Purchases::Types::InvoicesUpdatePurchasesRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Purchases::Types::InvoicesUpdatePurchasesResponse]
      def invoices_update(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/purchases/invoices/update",
          body: Nordlet::Purchases::Types::InvoicesUpdatePurchasesRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Purchases::Types::InvoicesUpdatePurchasesResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Mark a draft, registered or reversed purchase invoice as deleted. Deleting a registered invoice also removes its
      # registration journal transaction and cancels its pending prepaid-expense releases; it answers 409 in the cases
      # where `purchases/invoices/reverse` does (registered credit notes credit it, payments are matched to it, it moved
      # stock or is the source of a landed cost). Deleting a reversed invoice also removes its registration and reversal
      # journal transactions. Both answer 409 when the date of a removed journal transaction is in a locked period or
      # when prepaid-expense releases of the invoice were posted. A document capture linked to it goes back to
      # `extracted` (or `pending` when it has no extraction) and can be confirmed again.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Purchases::Types::InvoicesDeletePurchasesRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Purchases::Types::InvoicesDeletePurchasesResponse]
      def invoices_delete(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/purchases/invoices/delete",
          body: Nordlet::Purchases::Types::InvoicesDeletePurchasesRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Purchases::Types::InvoicesDeletePurchasesResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Propose an account and a VAT type for each line of a supplier document before it is created, each with the
      # reason. The account is, in this order: the account of the same item on the supplier's latest registered document
      # that names one, the item's purchase account (product) or expense account, the account of a line without an item
      # on the supplier's latest registered document, the `purchases.goodsForResale` (product) or
      # `purchases.defaultExpense` rule. The VAT type is the one of the same item, else of any line, on the supplier's
      # latest registered document whose type is still valid on `documentDate` and, for a domestic type, has the line's
      # `vatRatePercent`; else it comes from the supplier's country and VAT status: domestic supplier, the domestic
      # purchase types of the line's rate (category S, or Z and E at 0 %); supplier in another EU country with a VAT
      # number that did not fail the VIES check and no VAT charged (`vatAmount` 0 or left out), the intra-Community
      # acquisition types (category K); supplier outside the EU with no VAT charged, the types outside the scope of VAT
      # (category O) for imported goods. A service from abroad gets no type from the country, because the VAT types do
      # not record whether a reverse-charge type is for services from the EU, from outside the EU or domestic.
      # `vatCandidates` lists the types that fit and `vatClassifierCode` is set only when exactly one fits. Types with a
      # deductible share, pro-rata, triangular, line-share or customs import VAT are never proposed from the country. A
      # company that is not a VAT payer gets no VAT type. Nothing is stored.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Purchases::Types::InvoicesProposeLinesPurchasesRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Purchases::Types::InvoicesProposeLinesPurchasesResponse]
      def invoices_propose_lines(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/purchases/invoices/propose-lines",
          body: Nordlet::Purchases::Types::InvoicesProposeLinesPurchasesRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Purchases::Types::InvoicesProposeLinesPurchasesResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Register a draft purchase invoice or credit note: posts the journal entry dated `registrationDate` (default the
      # document date) and sets the status to `registered`. The entry debits each line's expense account (the line's
      # `accountCode`, else the item's purchase or expense account, else the operation type's expense account, else the
      # `purchases.goodsForResale` or `purchases.defaultExpense` rule account), debits VAT receivable with the
      # deductible VAT (the share of the line's VAT that its VAT type allows to deduct; the rest, and all VAT of a
      # company that is not a VAT payer, is booked into the expense), credits payables (the operation type's credit
      # account when set) and credits output VAT for self-assessed VAT (reverse charge, intra-EU acquisitions and import
      # VAT the buyer declares in its VAT return); a line whose VAT type is import VAT assessed by customs posts only
      # its VAT, owed to the document's partner, and is not received into stock; a credit note posts the reverse. Lines
      # with `deferralStartDate` and `deferralEndDate` are debited to the `purchases.prepaidExpenses` account instead
      # and get a monthly release schedule for `purchases/deferrals/post`. With `warehouseId` the product lines of an
      # invoice are received into stock at their base-currency cost, into the lot named by the line's `lotNumber` (an
      # unknown lot is created, and the line's `expiryDate` is stored on a lot that has none) (422 on an order-linked
      # invoice, whose goods arrive through `purchases/receipts/create`, for a line that is also deferred and for a lot-
      # or serial-tracked item without `lotNumber`); `returnFromStock` on a credit note that credits an invoice takes
      # the goods back out of stock at their FIFO cost and books the difference to the credited amount on the
      # `inventory.cogs` account (422 on an invoice, without `creditedInvoiceId`, or when no goods of the credited
      # invoice are in stock). A credit note that credits a registered invoice in the same currency is applied to it as
      # a payment up to the open amount. Refused with 409 when already registered or the accounting period is locked,
      # and with 422 when the credit notes would exceed the credited invoice, the gross total differs from what the
      # lines give by more than 0.01 (or the converted amounts by more than their conversion rounding), a posting
      # account is missing or no exchange rate exists for the date, or, for a Bulgarian VAT payer, when
      # `registrationDate` falls in a month whose VAT return was filed and whose deadline has passed (a document missing
      # from a filed return goes into the purchase ledger of the period in which it is found, ЗДДС чл. 126, ал. 3, т.
      # 1). Emits `purchase_invoice.registered`, `purchase_invoice.paid` when the credited invoice becomes fully paid,
      # and `stock.changed` when stock moves. `warnings` carries the VAT type warnings of `purchases/invoices/create`
      # and `prorata_not_set` when a line is on a pro-rata VAT type and no percentage is set for the fiscal year with
      # `declarations/vat-prorata/set` (the line then deducts 100 %; with a percentage it deducts that share and the
      # rest goes into the line expense). A draft whose stored gross total is the net plus VAT of its lines, as drafts
      # saved before import VAT types left it out of the amount owed, is registered with the gross total the lines give.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Purchases::Types::InvoicesRegisterPurchasesRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Purchases::Types::InvoicesRegisterPurchasesResponse]
      def invoices_register(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/purchases/invoices/register",
          body: Nordlet::Purchases::Types::InvoicesRegisterPurchasesRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Purchases::Types::InvoicesRegisterPurchasesResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # List the monthly release rows that `purchases/invoices/register` creates for lines booked as prepaid expenses,
      # each with its amount, expense and prepaid account and `status` (`pending`, `posted`, `cancelled`). Filterable by
      # `invoiceId`, `status` and `scheduleDate`; sortable by `scheduleDate`.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Purchases::Types::DeferralsListPurchasesRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Purchases::Types::DeferralsListPurchasesResponse]
      def deferrals_list(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/purchases/deferrals/list",
          body: Nordlet::Purchases::Types::DeferralsListPurchasesRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Purchases::Types::DeferralsListPurchasesResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Post every `pending` prepaid-expense release row dated on or before `asOfDate` (default today in the company's
      # time zone): one journal entry per schedule date debiting the expense account and crediting the prepaid account,
      # and the rows become `posted`. A row dated in a locked accounting period is posted on the first day of the first
      # open period after it, even when that day is after `asOfDate`. The scheduled job `expense-deferrals` runs the
      # same release for every active company.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Purchases::Types::DeferralsPostPurchasesRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Purchases::Types::DeferralsPostPurchasesResponse]
      def deferrals_post(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/purchases/deferrals/post",
          body: Nordlet::Purchases::Types::DeferralsPostPurchasesRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Purchases::Types::DeferralsPostPurchasesResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # List purchase invoices and credit notes without lines, with the supplier's `partnerName`. Filterable by
      # `partnerId`, `type`, `status`, `paymentStatus`, `documentNumber`, `documentDate`, `currency`, `operationTypeId`,
      # `purchaseOrderId`, `grossTotal`, `netTotal`, `vatTotal` and `dueDate`; sortable by `createdAt`, `documentDate`,
      # `documentNumber`, `grossTotal`, `dueDate`, `status`, `paymentStatus` and `partnerName` (the name of the
      # supplier).
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Purchases::Types::InvoicesListPurchasesRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Purchases::Types::InvoicesListPurchasesResponse]
      def invoices_list(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/purchases/invoices/list",
          body: Nordlet::Purchases::Types::InvoicesListPurchasesRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Purchases::Types::InvoicesListPurchasesResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Posts a journal entry dated `date` (default the registration date) that mirrors the document's entry (debits and
      # credits swapped), reverses the prepaid-expense releases already posted for it, cancels its pending releases and
      # sets the status to `reversed` with the reason. The reversed document leaves the VAT returns, the open items and
      # payment matching, and its supplier `documentNumber` can be entered again. `date` must be in the month of the
      # registration date and not before it (422; correct an earlier month with a credit note). Answers 409 when the
      # document is not registered, when the accounting period of `date` is locked (naming the period), when registered
      # credit notes credit it, when payments are matched to it (naming them; unmatch them first), and when it moved
      # goods in or out of stock or is the source of a landed cost (post a credit note with `returnFromStock` instead).
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Purchases::Types::InvoicesReversePurchasesRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Purchases::Types::InvoicesReversePurchasesResponse]
      def invoices_reverse(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/purchases/invoices/reverse",
          body: Nordlet::Purchases::Types::InvoicesReversePurchasesRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Purchases::Types::InvoicesReversePurchasesResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Create a draft purchase order for a supplier. Lines without a unit price take the item's supplier or purchase
      # price; `orderNumber` comes from the `purchase_order` series with prefix PO when not given; `currency` defaults
      # to the company's invoice currency; `documentRef` links an uploaded file to the order. A number already in use is
      # refused with 409. The order continues with `purchases/orders/submit`, `purchases/orders/approve` and
      # `purchases/receipts/create`.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Purchases::Types::OrdersCreatePurchasesRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Purchases::Types::OrdersCreatePurchasesResponse]
      def orders_create(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/purchases/orders/create",
          body: Nordlet::Purchases::Types::OrdersCreatePurchasesRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Purchases::Types::OrdersCreatePurchasesResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Change a draft purchase order (409 once it is submitted); only the fields sent are changed. `lines` replace all
      # existing lines and the totals are recomputed.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Purchases::Types::OrdersUpdatePurchasesRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Purchases::Types::OrdersUpdatePurchasesResponse]
      def orders_update(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/purchases/orders/update",
          body: Nordlet::Purchases::Types::OrdersUpdatePurchasesRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Purchases::Types::OrdersUpdatePurchasesResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Return one purchase order with its lines; each line carries `receivedQty` and `remainingQty`.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Purchases::Types::OrdersGetPurchasesRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Purchases::Types::OrdersGetPurchasesResponse]
      def orders_get(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/purchases/orders/get",
          body: Nordlet::Purchases::Types::OrdersGetPurchasesRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Purchases::Types::OrdersGetPurchasesResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # List purchase orders without lines, with the supplier's `partnerName`. Filterable by `partnerId`, `status`,
      # `orderNumber`, `orderDate`, `currency` and `grossTotal`; sortable by `createdAt`, `orderDate`, `orderNumber`,
      # `grossTotal`, `status` and `partnerName` (the name of the supplier).
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Purchases::Types::OrdersListPurchasesRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Purchases::Types::OrdersListPurchasesResponse]
      def orders_list(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/purchases/orders/list",
          body: Nordlet::Purchases::Types::OrdersListPurchasesRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Purchases::Types::OrdersListPurchasesResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Move a `draft` purchase order to `submitted` for approval (409 from any other status). `reason` is kept in the
      # audit log.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Purchases::Types::OrdersSubmitPurchasesRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Purchases::Types::OrdersSubmitPurchasesResponse]
      def orders_submit(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/purchases/orders/submit",
          body: Nordlet::Purchases::Types::OrdersSubmitPurchasesRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Purchases::Types::OrdersSubmitPurchasesResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Approve a `submitted` purchase order (409 from any other status), recording who approved it and when; needs the
      # `purchases:approve` scope. Goods are then received with `purchases/receipts/create`. Emits
      # `purchase_order.approved`.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Purchases::Types::OrdersApprovePurchasesRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Purchases::Types::OrdersApprovePurchasesResponse]
      def orders_approve(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/purchases/orders/approve",
          body: Nordlet::Purchases::Types::OrdersApprovePurchasesRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Purchases::Types::OrdersApprovePurchasesResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Send a `submitted` purchase order back to `draft` (409 from any other status); needs the `purchases:approve`
      # scope. `reason` is kept in the audit log.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Purchases::Types::OrdersRejectPurchasesRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Purchases::Types::OrdersRejectPurchasesResponse]
      def orders_reject(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/purchases/orders/reject",
          body: Nordlet::Purchases::Types::OrdersRejectPurchasesRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Purchases::Types::OrdersRejectPurchasesResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Cancel a `draft`, `submitted` or `approved` purchase order (409 from any other status, or when the order already
      # has a goods receipt).
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Purchases::Types::OrdersCancelPurchasesRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Purchases::Types::OrdersCancelPurchasesResponse]
      def orders_cancel(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/purchases/orders/cancel",
          body: Nordlet::Purchases::Types::OrdersCancelPurchasesRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Purchases::Types::OrdersCancelPurchasesResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Close an `approved`, `partially_received` or `received` purchase order (409 from any other status); a closed
      # order accepts no further goods receipts.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Purchases::Types::OrdersClosePurchasesRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Purchases::Types::OrdersClosePurchasesResponse]
      def orders_close(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/purchases/orders/close",
          body: Nordlet::Purchases::Types::OrdersClosePurchasesRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Purchases::Types::OrdersClosePurchasesResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Mark a `draft` purchase order as deleted (409 once it is submitted).
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Purchases::Types::OrdersDeletePurchasesRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Purchases::Types::OrdersDeletePurchasesResponse]
      def orders_delete(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/purchases/orders/delete",
          body: Nordlet::Purchases::Types::OrdersDeletePurchasesRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Purchases::Types::OrdersDeletePurchasesResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Record a goods receipt against an `approved` or `partially_received` purchase order (409 otherwise), numbered
      # from the `goods_receipt` series with prefix GR. Lines whose item is a product go into stock in `warehouseId`,
      # else the order's warehouse (422 when neither is set), at their share of the order line's net amount converted at
      # the receipt date's rate; `lotNumber` and `expiryDate` receive them into a lot, and an item that needs lot or
      # serial tracking is refused with 422 without one. A quantity above the line's remaining quantity is refused with
      # 409; the order becomes `received` when every line is fully received, else `partially_received`. Emits
      # `goods_receipt.posted`, `stock.changed` and, when fully received, `purchase_order.received`.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Purchases::Types::ReceiptsCreatePurchasesRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Purchases::Types::ReceiptsCreatePurchasesResponse]
      def receipts_create(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/purchases/receipts/create",
          body: Nordlet::Purchases::Types::ReceiptsCreatePurchasesRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Purchases::Types::ReceiptsCreatePurchasesResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Return one goods receipt with its lines and their stock movement ids.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Purchases::Types::ReceiptsGetPurchasesRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Purchases::Types::ReceiptsGetPurchasesResponse]
      def receipts_get(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/purchases/receipts/get",
          body: Nordlet::Purchases::Types::ReceiptsGetPurchasesRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Purchases::Types::ReceiptsGetPurchasesResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # List goods receipts without lines. Filterable by `orderId`, `warehouseId`, `receiptDate` and `receiptNumber`;
      # sortable by `createdAt` and `receiptDate`.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Purchases::Types::ReceiptsListPurchasesRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Purchases::Types::ReceiptsListPurchasesResponse]
      def receipts_list(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/purchases/receipts/list",
          body: Nordlet::Purchases::Types::ReceiptsListPurchasesRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Purchases::Types::ReceiptsListPurchasesResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Compare a purchase invoice with its linked purchase order and the goods received so far, grouped by item (by
      # description for lines without one). Each row is `matched`, `not_received` (invoiced but nothing received),
      # `over_invoiced` (invoiced more than received), `price_mismatch` (unit price differs by more than
      # `priceTolerancePercent`), `not_on_order` or `not_invoiced`; `status` is `mismatched` when any row other than
      # `not_invoiced` is not matched. Refused with 422 when the invoice has no `purchaseOrderId` or its currency
      # differs from the order's. Nothing is changed.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Purchases::Types::InvoicesMatchPurchasesRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Purchases::Types::InvoicesMatchPurchasesResponse]
      def invoices_match(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/purchases/invoices/match",
          body: Nordlet::Purchases::Types::InvoicesMatchPurchasesRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Purchases::Types::InvoicesMatchPurchasesResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end
    end
  end
end
