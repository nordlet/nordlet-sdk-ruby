# frozen_string_literal: true

module Nordlet
  module Partners
    class Client
      # @param client [Nordlet::Internal::Http::RawClient]
      #
      # @return [void]
      def initialize(client:)
        @client = client
      end

      # Adds an address of type billing, shipping, registered or other to the partner in `partnerId`.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Partners::Types::AddressesCreatePartnersRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Partners::Types::AddressesCreatePartnersResponse]
      def addresses_create(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/partners/addresses/create",
          body: Nordlet::Partners::Types::AddressesCreatePartnersRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Partners::Types::AddressesCreatePartnersResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Changes the given fields of a partner address.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Partners::Types::AddressesUpdatePartnersRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Partners::Types::AddressesUpdatePartnersResponse]
      def addresses_update(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/partners/addresses/update",
          body: Nordlet::Partners::Types::AddressesUpdatePartnersRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Partners::Types::AddressesUpdatePartnersResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Deletes a partner address.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Partners::Types::AddressesDeletePartnersRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Partners::Types::AddressesDeletePartnersResponse]
      def addresses_delete(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/partners/addresses/delete",
          body: Nordlet::Partners::Types::AddressesDeletePartnersRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Partners::Types::AddressesDeletePartnersResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Lists partner addresses; filterable by `partnerId`, `type` and `city`, sortable by `createdAt`.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Partners::Types::AddressesListPartnersRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Partners::Types::AddressesListPartnersResponse]
      def addresses_list(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/partners/addresses/list",
          body: Nordlet::Partners::Types::AddressesListPartnersRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Partners::Types::AddressesListPartnersResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Adds a contact person to the partner in `partnerId`.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Partners::Types::ContactsCreatePartnersRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Partners::Types::ContactsCreatePartnersResponse]
      def contacts_create(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/partners/contacts/create",
          body: Nordlet::Partners::Types::ContactsCreatePartnersRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Partners::Types::ContactsCreatePartnersResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Changes the given fields of a partner contact.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Partners::Types::ContactsUpdatePartnersRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Partners::Types::ContactsUpdatePartnersResponse]
      def contacts_update(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/partners/contacts/update",
          body: Nordlet::Partners::Types::ContactsUpdatePartnersRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Partners::Types::ContactsUpdatePartnersResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Deletes a partner contact.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Partners::Types::ContactsDeletePartnersRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Partners::Types::ContactsDeletePartnersResponse]
      def contacts_delete(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/partners/contacts/delete",
          body: Nordlet::Partners::Types::ContactsDeletePartnersRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Partners::Types::ContactsDeletePartnersResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Lists partner contacts; filterable by `partnerId`, `name` and `email`, sortable by `createdAt`.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Partners::Types::ContactsListPartnersRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Partners::Types::ContactsListPartnersResponse]
      def contacts_list(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/partners/contacts/list",
          body: Nordlet::Partners::Types::ContactsListPartnersRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Partners::Types::ContactsListPartnersResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Adds a bank account to the partner in `partnerId`, identified by `iban` or, where the country has no IBAN, by
      # `bankAccountNumber` with `bankCode` (sort code, routing number); one of them is required (422). The IBAN is
      # stored without spaces in upper case and the bank code and account number without spaces and hyphens; an IBAN
      # whose check digits fail (ISO 13616) is refused with 422 and an account the partner already has with 409. With
      # `isDefault` true the partner's other accounts lose their default mark.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Partners::Types::BankAccountsCreatePartnersRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Partners::Types::BankAccountsCreatePartnersResponse]
      def bank_accounts_create(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/partners/bank-accounts/create",
          body: Nordlet::Partners::Types::BankAccountsCreatePartnersRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Partners::Types::BankAccountsCreatePartnersResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Changes the given fields of a partner bank account. A new IBAN is stored without spaces in upper case and is
      # refused with 422 when its check digits fail (ISO 13616) and with 409 when the partner already has it; when the
      # account is the default after the change, the partner's other accounts lose their default mark.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Partners::Types::BankAccountsUpdatePartnersRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Partners::Types::BankAccountsUpdatePartnersResponse]
      def bank_accounts_update(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/partners/bank-accounts/update",
          body: Nordlet::Partners::Types::BankAccountsUpdatePartnersRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Partners::Types::BankAccountsUpdatePartnersResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Deletes a partner bank account.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Partners::Types::BankAccountsDeletePartnersRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Partners::Types::BankAccountsDeletePartnersResponse]
      def bank_accounts_delete(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/partners/bank-accounts/delete",
          body: Nordlet::Partners::Types::BankAccountsDeletePartnersRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Partners::Types::BankAccountsDeletePartnersResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Lists partner bank accounts; filterable by `partnerId` and `iban`, sortable by `createdAt`.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Partners::Types::BankAccountsListPartnersRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Partners::Types::BankAccountsListPartnersResponse]
      def bank_accounts_list(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/partners/bank-accounts/list",
          body: Nordlet::Partners::Types::BankAccountsListPartnersRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Partners::Types::BankAccountsListPartnersResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Lists the files attached to a partner, newest first. `partners/create` attaches one with `documentRef`, and
      # `leads/convert` moves the lead's files here.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Partners::Types::FilesListPartnersRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Partners::Types::FilesListPartnersResponse]
      def files_list(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/partners/files/list",
          body: Nordlet::Partners::Types::FilesListPartnersRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Partners::Types::FilesListPartnersResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Runs the overdue selection of the daily debt-reminder job for this company as of the company's current date and
      # returns the overdue reminders it would send, without sending or recording anything. A partner is included when
      # it has `autoDebtReminder`, is active, has an e-mail address, got no overdue reminder in the last `repeatDays`
      # days (`partners/debt-reminders/settings/get`) and has issued invoices or advance invoices with
      # `debtRemindersEnabled` past their due date with an unpaid remainder; the interest per invoice is the remainder
      # times the partner's `lateInterestPercent` times the days late over 365, and the totals are per currency. Sent
      # reminders are listed by `partners/debt-reminders/list`.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Partners::Types::DebtRemindersPreviewPartnersRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Partners::Types::DebtRemindersPreviewPartnersResponse]
      def debt_reminders_preview(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/partners/debt-reminders/preview",
          body: Nordlet::Partners::Types::DebtRemindersPreviewPartnersRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Partners::Types::DebtRemindersPreviewPartnersResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Lists the debt reminders the daily job has sent, one row per partner and currency with the ids of the invoices
      # it covered and its `kind` (`before_due` or `overdue`); filterable by `partnerId`, sortable by `sentAt`.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Partners::Types::DebtRemindersListPartnersRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Partners::Types::DebtRemindersListPartnersResponse]
      def debt_reminders_list(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/partners/debt-reminders/list",
          body: Nordlet::Partners::Types::DebtRemindersListPartnersRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Partners::Types::DebtRemindersListPartnersResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Returns the debt-reminder schedule of the company: `daysBefore`, the days before the due date on which the first
      # reminder is sent (null when no reminder is sent before the due date), and `repeatDays`, the days between overdue
      # reminders to a partner.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Partners::Types::DebtRemindersSettingsGetPartnersRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Partners::Types::DebtRemindersSettingsGetPartnersResponse]
      def debt_reminders_settings_get(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/partners/debt-reminders/settings/get",
          body: Nordlet::Partners::Types::DebtRemindersSettingsGetPartnersRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Partners::Types::DebtRemindersSettingsGetPartnersResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Changes the given fields of the company's debt-reminder schedule. `daysBefore` (1 to 90, or null to send nothing
      # before the due date) makes the daily job send one "payment due soon" reminder per invoice that many days before
      # its due date; `repeatDays` (1 to 90) is the number of days between overdue reminders to a partner. Only partners
      # with `autoDebtReminder` get reminders, and only for invoices with `debtRemindersEnabled`. A body without fields
      # is refused with 400.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Partners::Types::DebtRemindersSettingsUpdatePartnersRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Partners::Types::DebtRemindersSettingsUpdatePartnersResponse]
      def debt_reminders_settings_update(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/partners/debt-reminders/settings/update",
          body: Nordlet::Partners::Types::DebtRemindersSettingsUpdatePartnersRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Partners::Types::DebtRemindersSettingsUpdatePartnersResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Returns the next reminder the daily debt-reminder job would send for each unpaid issued invoice or advance
      # invoice with `debtRemindersEnabled` of the partners that get reminders (`autoDebtReminder`, active, with an
      # e-mail address), as of the company's current date and sorted by `date`. A `before_due` reminder is sent once per
      # invoice, `daysBefore` days before its due date or on the first daily run after that while the due date is still
      # ahead; `overdue` reminders start the day after the due date and repeat every `repeatDays` days per partner,
      # counting only overdue reminders. Nothing is sent or recorded.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Partners::Types::DebtRemindersUpcomingPartnersRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Partners::Types::DebtRemindersUpcomingPartnersResponse]
      def debt_reminders_upcoming(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/partners/debt-reminders/upcoming",
          body: Nordlet::Partners::Types::DebtRemindersUpcomingPartnersRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Partners::Types::DebtRemindersUpcomingPartnersResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Checks a VAT number against VIES, or a UK number (`GB` and 9 or 12 digits) with HMRC's Check a UK VAT number
      # service, either a free `vatCode` or the VAT code of the partner in `partnerId` (exactly one of the two); a code
      # without an EU country prefix and 2 to 12 alphanumeric characters or a UK prefix and 9 or 12 digits is refused
      # with 422, as is a partner without a VAT code, and a VIES or HMRC outage, or a UK check that is not set up,
      # answers 503. A UK check gives HMRC's consultation number as `requestIdentifier` when the company's own `vatCode`
      # is a UK number HMRC knows. With a partner the outcome is written to it (`vatValid`, `vatValidatedAt`): an
      # invalid number or a VIES name that shares no word with the partner's name opens or refreshes the partner's VAT
      # review (`vat_review.opened`), a VIES failure opens one with reason `service_error`, and a valid matching number
      # resolves the open review as `revalidated` (`vat_review.resolved`). Reviews are listed and closed with
      # `partners/vat-reviews/list` and `partners/vat-reviews/resolve`.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Partners::Types::ValidateVatPartnersRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Partners::Types::ValidateVatPartnersResponse]
      def validate_vat(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/partners/validate-vat",
          body: Nordlet::Partners::Types::ValidateVatPartnersRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Partners::Types::ValidateVatPartnersResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Reads a UK company from the Companies House register by `companyNumber` (letters and digits; spaces are removed
      # and letters upper-cased): its name, status, type, incorporation and cessation dates, registered office address
      # (`subdivision` from the office's country: England, Wales, Scotland or Northern Ireland), accounting reference
      # date, the next due dates of its accounts and confirmation statement, and SIC codes. Nothing is stored. A number
      # Companies House does not know answers 404; a lookup that is not set up, Companies House being unreachable or its
      # rate limit answers 503.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Partners::Types::CompaniesHouseGetPartnersRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Partners::Types::CompaniesHouseGetPartnersResponse]
      def companies_house_get(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/partners/companies-house/get",
          body: Nordlet::Partners::Types::CompaniesHouseGetPartnersRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Partners::Types::CompaniesHouseGetPartnersResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Records a US customer's Streamlined Sales Tax certificate of exemption (SSTGB form F0003) for one of its 24
      # member states (`state`, such as `US-OH`; 422 for another state and for a company outside the US): the reasons of
      # section 4 (A to M; `otherReason` explains L), `reasonDetail` for the department, name or number the form asks
      # with a reason, the business type of section 3 (01 to 20; `otherBusinessType` explains 20), the ID number of
      # section 5 and the state or country that issued it, `singlePurchaseReference` (section 1: the purchase order
      # number the certificate is for; unset makes it a blanket certificate), the signer (not needed for an electronic
      # certificate) and `receivedOn`, the day the seller received it. An invoice or credit note with sales tax for that
      # state is then charged no sales tax when the certificate covers it: received no later than 90 days after the
      # issue date, not cancelled by then, for a single purchase only on the document whose `orderNumber` is the
      # reference, and for a blanket certificate only while purchases under it are no more than 12 months apart.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Partners::Types::SalesTaxExemptionsCreatePartnersRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Partners::Types::SalesTaxExemptionsCreatePartnersResponse]
      def sales_tax_exemptions_create(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/partners/sales-tax-exemptions/create",
          body: Nordlet::Partners::Types::SalesTaxExemptionsCreatePartnersRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Partners::Types::SalesTaxExemptionsCreatePartnersResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Lists the certificates of exemption recorded with `partners/sales-tax-exemptions/create`, of one partner when
      # `partnerId` is given, by state and the day they were received. Answers 422 for a company outside the US.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Partners::Types::SalesTaxExemptionsListPartnersRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Partners::Types::SalesTaxExemptionsListPartnersResponse]
      def sales_tax_exemptions_list(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/partners/sales-tax-exemptions/list",
          body: Nordlet::Partners::Types::SalesTaxExemptionsListPartnersRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Partners::Types::SalesTaxExemptionsListPartnersResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Records that the customer cancelled a certificate of exemption on `cancelledOn`; documents issued from that day
      # are charged sales tax again. The certificate is kept for the records. Answers 404 for an unknown or already
      # cancelled certificate and 422 for a company outside the US.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Partners::Types::SalesTaxExemptionsCancelPartnersRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Partners::Types::SalesTaxExemptionsCancelPartnersResponse]
      def sales_tax_exemptions_cancel(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/partners/sales-tax-exemptions/cancel",
          body: Nordlet::Partners::Types::SalesTaxExemptionsCancelPartnersRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Partners::Types::SalesTaxExemptionsCancelPartnersResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Lists the VAT reviews opened by VIES checks of partners' VAT codes, with reason `invalid`, `name_mismatch` or
      # `service_error`; filterable by `partnerId`, `status`, `reason` and `vatCode`, sortable by `createdAt`,
      # `partnerName` (the name of the partner), `vatCode`, `reason`, `details` (the service message for a service
      # error, else the name found in VIES) and `resolution`.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Partners::Types::VatReviewsListPartnersRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Partners::Types::VatReviewsListPartnersResponse]
      def vat_reviews_list(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/partners/vat-reviews/list",
          body: Nordlet::Partners::Types::VatReviewsListPartnersRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Partners::Types::VatReviewsListPartnersResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Closes an open VAT review as `confirmed_valid`, `confirmed_invalid` or `dismissed`, with an optional note. The
      # first two also set the partner's `vatValid` and stamp `vatValidatedAt` when the partner still carries the
      # reviewed VAT code; `dismissed` leaves the partner unchanged. A review that is already resolved answers 409;
      # emits `vat_review.resolved`.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Partners::Types::VatReviewsResolvePartnersRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Partners::Types::VatReviewsResolvePartnersResponse]
      def vat_reviews_resolve(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/partners/vat-reviews/resolve",
          body: Nordlet::Partners::Types::VatReviewsResolvePartnersRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Partners::Types::VatReviewsResolvePartnersResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Creates a partner; without `isCustomer` it is a customer unless `isSupplier` is true. `groupId`, `statusId` and
      # `priceListId` must belong to the company; without `legalCountryClass` the class is derived from the address
      # country (`domestic` for the company's own country, `eu` or `non_eu`); `documentRef` attaches an uploaded file
      # that is not yet linked to a record; a `code` already used by a live partner of the company is refused with 409.
      # A `vatCode` is checked at once against VIES, or a UK number with HMRC and the result stored on the partner: an
      # invalid number, a VIES name that shares no word with the partner's name, or a VIES failure opens a VAT review
      # (`vat_review.opened`), while a code that neither service can check is stored unchecked (see
      # `partners/validate-vat`). An entry of `identifiers` that is not a partner identifier of the company's country or
      # does not have its format is refused with 422.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Partners::Types::CreatePartnersRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Partners::Types::CreatePartnersResponse]
      def create(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/partners/create",
          body: Nordlet::Partners::Types::CreatePartnersRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Partners::Types::CreatePartnersResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Returns the live partner matched by `code`, then `vatCode` (compared without spaces, dots and dashes and without
      # regard to case), then `email` (at least one is required), or creates one from the body with the same validation
      # and VIES check as `partners/create`; `created` says which happened. Without `isCustomer` a new partner is a
      # customer unless `isSupplier` is true. A creation that loses a race on the partner code returns the partner the
      # other call created. An `iban` (check digits validated as in `partners/bank-accounts/create`, 422 when they fail)
      # is added as a bank account of the returned partner when the partner does not have it yet; it becomes the default
      # account when the partner has none.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Partners::Types::FindOrCreatePartnersRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Partners::Types::FindOrCreatePartnersResponse]
      def find_or_create(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/partners/find-or-create",
          body: Nordlet::Partners::Types::FindOrCreatePartnersRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Partners::Types::FindOrCreatePartnersResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Returns one partner; a deleted partner answers 404.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Partners::Types::GetPartnersRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Partners::Types::GetPartnersResponse]
      def get(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/partners/get",
          body: Nordlet::Partners::Types::GetPartnersRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Partners::Types::GetPartnersResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Changes the given fields of a partner; the clearable fields accept null. `identifiers` replaces the stored set
      # (null clears it); an entry that is not a partner identifier of the company's country or does not have its format
      # is refused with 422. A new address country re-derives `legalCountryClass` unless the class is given, and a
      # `code` already used by another live partner of the company is refused with 409. A changed `vatCode` resets the
      # VIES result and is checked at once as in `partners/create`; a removed code, or one that neither service can
      # check, resolves the partner's open VAT review as `superseded` (`vat_review.resolved`).
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Partners::Types::UpdatePartnersRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Partners::Types::UpdatePartnersResponse]
      def update(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/partners/update",
          body: Nordlet::Partners::Types::UpdatePartnersRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Partners::Types::UpdatePartnersResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Marks a partner as deleted; it no longer appears in lists or lookups.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Partners::Types::DeletePartnersRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Partners::Types::DeletePartnersResponse]
      def delete(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/partners/delete",
          body: Nordlet::Partners::Types::DeletePartnersRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Partners::Types::DeletePartnersResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Moves every row that references the duplicate `sourceId` through a foreign key to partners (looked up in the
      # database catalogue, within the company) to `targetId`, then marks the source partner as deleted; `moved` lists
      # the tables, columns and row counts. Merging a partner into itself is 422, and when both partners hold the same
      # unique entry (for example the same IBAN or item supplier row) the merge is refused with 409 until it is removed
      # from one of them. When the kept partner has an open VAT review, the duplicate's open review is resolved as
      # `superseded` (`vat_review.resolved`).
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Partners::Types::MergePartnersRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Partners::Types::MergePartnersResponse]
      def merge(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/partners/merge",
          body: Nordlet::Partners::Types::MergePartnersRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Partners::Types::MergePartnersResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Removes birth date, self-employment certificate number, email, phone, address, notes, contacts, addresses and
      # bank accounts, then hides the partner. The name, code and VAT number stay because issued invoices must keep
      # identifying the counterparty for the statutory retention period.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Partners::Types::AnonymizePartnersRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Partners::Types::AnonymizePartnersResponse]
      def anonymize(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/partners/anonymize",
          body: Nordlet::Partners::Types::AnonymizePartnersRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Partners::Types::AnonymizePartnersResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Lists live partners; filterable by `name`, `code`, `vatCode`, `email`, `type`, `isCustomer`, `isSupplier`,
      # `isActive`, `legalCountryClass`, `isEmployee`, `groupId`, `statusId` and `nextCallDate`, sortable by `name`,
      # `code`, `createdAt`, `nextCallDate`, `rating`, `vatCode`, `vatValid` and `roles` (customer and supplier flags).
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Partners::Types::ListPartnersRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Partners::Types::ListPartnersResponse]
      def list(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/partners/list",
          body: Nordlet::Partners::Types::ListPartnersRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Partners::Types::ListPartnersResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Creates a partner group; a `code` already used by a group of the company is refused with 409.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Partners::Types::GroupsCreatePartnersRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Partners::Types::GroupsCreatePartnersResponse]
      def groups_create(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/partners/groups/create",
          body: Nordlet::Partners::Types::GroupsCreatePartnersRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Partners::Types::GroupsCreatePartnersResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Changes the code or name of a partner group; a code already used by another group of the company is refused with
      # 409.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Partners::Types::GroupsUpdatePartnersRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Partners::Types::GroupsUpdatePartnersResponse]
      def groups_update(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/partners/groups/update",
          body: Nordlet::Partners::Types::GroupsUpdatePartnersRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Partners::Types::GroupsUpdatePartnersResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Deletes a partner group; a group still assigned to a live partner is refused with 409.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Partners::Types::GroupsDeletePartnersRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Partners::Types::GroupsDeletePartnersResponse]
      def groups_delete(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/partners/groups/delete",
          body: Nordlet::Partners::Types::GroupsDeletePartnersRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Partners::Types::GroupsDeletePartnersResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Lists the company's partner groups ordered by code.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Partners::Types::GroupsListPartnersRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Partners::Types::GroupsListPartnersResponse]
      def groups_list(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/partners/groups/list",
          body: Nordlet::Partners::Types::GroupsListPartnersRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Partners::Types::GroupsListPartnersResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Creates a partner status with a `sortOrder`; a `code` already used by a status of the company is refused with
      # 409.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Partners::Types::StatusesCreatePartnersRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Partners::Types::StatusesCreatePartnersResponse]
      def statuses_create(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/partners/statuses/create",
          body: Nordlet::Partners::Types::StatusesCreatePartnersRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Partners::Types::StatusesCreatePartnersResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Changes the code, name or sort order of a partner status; a code already used by another status of the company
      # is refused with 409.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Partners::Types::StatusesUpdatePartnersRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Partners::Types::StatusesUpdatePartnersResponse]
      def statuses_update(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/partners/statuses/update",
          body: Nordlet::Partners::Types::StatusesUpdatePartnersRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Partners::Types::StatusesUpdatePartnersResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Deletes a partner status; a status still assigned to a live partner is refused with 409.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Partners::Types::StatusesDeletePartnersRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Partners::Types::StatusesDeletePartnersResponse]
      def statuses_delete(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/partners/statuses/delete",
          body: Nordlet::Partners::Types::StatusesDeletePartnersRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Partners::Types::StatusesDeletePartnersResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Lists the company's partner statuses ordered by sort order, then code.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Partners::Types::StatusesListPartnersRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Partners::Types::StatusesListPartnersResponse]
      def statuses_list(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/partners/statuses/list",
          body: Nordlet::Partners::Types::StatusesListPartnersRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Partners::Types::StatusesListPartnersResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Records an inquiry in status `new`, from a partner (`partnerId`) or from a contact given by `contactName` or
      # `contactEmail`; without any of the three it is refused with 422. `assignedUserId` must be a member of the
      # company. Emits `partner_inquiry.created`.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Partners::Types::InquiriesCreatePartnersRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Partners::Types::InquiriesCreatePartnersResponse]
      def inquiries_create(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/partners/inquiries/create",
          body: Nordlet::Partners::Types::InquiriesCreatePartnersRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Partners::Types::InquiriesCreatePartnersResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Changes the given fields of an inquiry; `partnerId` and `assignedUserId` accept null. Setting `status` to
      # `closed` stamps `closedAt`, and moving a closed inquiry to another status clears it.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Partners::Types::InquiriesUpdatePartnersRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Partners::Types::InquiriesUpdatePartnersResponse]
      def inquiries_update(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/partners/inquiries/update",
          body: Nordlet::Partners::Types::InquiriesUpdatePartnersRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Partners::Types::InquiriesUpdatePartnersResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Returns one inquiry with the name of its partner.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Partners::Types::InquiriesGetPartnersRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Partners::Types::InquiriesGetPartnersResponse]
      def inquiries_get(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/partners/inquiries/get",
          body: Nordlet::Partners::Types::InquiriesGetPartnersRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Partners::Types::InquiriesGetPartnersResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Lists inquiries with their partner names; filterable by `status`, `channel`, `partnerId`, `assignedUserId` and
      # `subject`, sortable by `createdAt` and `updatedAt`.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Partners::Types::InquiriesListPartnersRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Partners::Types::InquiriesListPartnersResponse]
      def inquiries_list(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/partners/inquiries/list",
          body: Nordlet::Partners::Types::InquiriesListPartnersRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Partners::Types::InquiriesListPartnersResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Compares a partner's open receivables plus an optional `additionalAmount` with its `creditLimit`. The open
      # receivables are the unpaid remainder of the partner's issued invoices, advance invoices and credit notes (credit
      # notes negative), converted to the company's base currency at each invoice's `fxRate`. Without a credit limit
      # `available` is null and `exceeded` is false.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Partners::Types::CreditCheckPartnersRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Partners::Types::CreditCheckPartnersResponse]
      def credit_check(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/partners/credit-check",
          body: Nordlet::Partners::Types::CreditCheckPartnersRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Partners::Types::CreditCheckPartnersResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end
    end
  end
end
