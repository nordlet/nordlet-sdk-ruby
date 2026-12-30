# frozen_string_literal: true

module Nordlet
  module Hr
    class Client
      # @param client [Nordlet::Internal::Http::RawClient]
      #
      # @return [void]
      def initialize(client:)
        @client = client
      end

      # Creates a job position with an optional code and name translations, for use in `hr/contracts/create`.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Hr::Types::PositionsCreateHrRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Hr::Types::PositionsCreateHrResponse]
      def positions_create(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/hr/positions/create",
          body: Nordlet::Hr::Types::PositionsCreateHrRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Hr::Types::PositionsCreateHrResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Changes the code, name or translations of a position; a null `translations` removes them.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Hr::Types::PositionsUpdateHrRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Hr::Types::PositionsUpdateHrResponse]
      def positions_update(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/hr/positions/update",
          body: Nordlet::Hr::Types::PositionsUpdateHrRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Hr::Types::PositionsUpdateHrResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Lists the company's positions; filterable and sortable by `name` and `code`.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Hr::Types::PositionsListHrRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Hr::Types::PositionsListHrResponse]
      def positions_list(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/hr/positions/list",
          body: Nordlet::Hr::Types::PositionsListHrRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Hr::Types::PositionsListHrResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Creates an employee record. `payrollOptions` holds the country-specific settings the payroll engine reads for
      # the person (see `hr/employees/fields`); `applyAllowance` defaults to true and `pensionAccumulation` to false,
      # except in a Croatian company, where an employee with a `birthDate` who is under 40 on the `hireDate` (today
      # without one) is in pension pillar II by default (Zakon o obveznim mirovinskim fondovima čl. 90 st. 1). An `iban`
      # whose check digits fail (ISO 13616), a `birthDate` in the future or before 1900, and a `personalCode` that is
      # not a valid OIB (Croatia) or DNI/NIE (Spain) are refused with 422.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Hr::Types::EmployeesCreateHrRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Hr::Types::EmployeesCreateHrResponse]
      def employees_create(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/hr/employees/create",
          body: Nordlet::Hr::Types::EmployeesCreateHrRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Hr::Types::EmployeesCreateHrResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Changes the given fields of an employee; a null clears the fields that allow it (code, personal code, birth
      # date, contact details, address, IBAN, social insurance number and start, hire date, notes). `status` and
      # `terminationDate` are set here too. An `iban` whose check digits fail (ISO 13616), a `birthDate` in the future
      # or before 1900, and a `personalCode` that is not a valid OIB (Croatia) or DNI/NIE (Spain) are refused with 422.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Hr::Types::EmployeesUpdateHrRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Hr::Types::EmployeesUpdateHrResponse]
      def employees_update(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/hr/employees/update",
          body: Nordlet::Hr::Types::EmployeesUpdateHrRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Hr::Types::EmployeesUpdateHrResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Reads one employee.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Hr::Types::EmployeesGetHrRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Hr::Types::EmployeesGetHrResponse]
      def employees_get(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/hr/employees/get",
          body: Nordlet::Hr::Types::EmployeesGetHrRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Hr::Types::EmployeesGetHrResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Attributes a filing of the company country needs about a person that the shared employee record does not carry,
      # such as the sex and place of birth an Italian income certificate asks for. Their values are kept in the
      # payrollOptions of the employee.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Hr::Types::EmployeesFieldsHrRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Hr::Types::EmployeesFieldsHrResponse]
      def employees_fields(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/hr/employees/fields",
          body: Nordlet::Hr::Types::EmployeesFieldsHrRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Hr::Types::EmployeesFieldsHrResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Lists the employees that are not deleted; filterable by `firstName`, `lastName`, `code`, `status` and `email`,
      # sortable by `lastName`, `code`, `email`, `hireDate`, `status`, `createdAt` and `activeContractNo` (the number of
      # the latest active contract).
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Hr::Types::EmployeesListHrRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Hr::Types::EmployeesListHrResponse]
      def employees_list(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/hr/employees/list",
          body: Nordlet::Hr::Types::EmployeesListHrRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Hr::Types::EmployeesListHrResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Marks the employee deleted; the record stays and no longer appears in lists or payroll runs.
      # `hr/employees/anonymize` also blanks the personal data.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Hr::Types::EmployeesDeleteHrRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Hr::Types::EmployeesDeleteHrResponse]
      def employees_delete(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/hr/employees/delete",
          body: Nordlet::Hr::Types::EmployeesDeleteHrRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Hr::Types::EmployeesDeleteHrResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Replaces the name with a placeholder and removes personal code, birth date, contact details, address, bank
      # account, social-insurance number, notes and sick-leave reasons. Payroll and contract rows stay linked to the
      # record for the statutory retention period.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Hr::Types::EmployeesAnonymizeHrRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Hr::Types::EmployeesAnonymizeHrResponse]
      def employees_anonymize(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/hr/employees/anonymize",
          body: Nordlet::Hr::Types::EmployeesAnonymizeHrRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Hr::Types::EmployeesAnonymizeHrResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Creates an employment contract for an employee. A `permanent` contract takes no `endDate` and a `fixed_term` one
      # requires it; the number comes from `contractNo` or, with `agreementId`, from the employee's agreement;
      # `workHours` defaults by `salaryType`; `payFrequency` (default `monthly`) is the pay period of the payroll runs
      # that pay the contract, one of `payroll/frequencies/list`. Answers 422 when the end date is before the start or
      # the company country's payroll engine does not calculate the pay frequency, and 409 when the employee already has
      # a contract overlapping the period (end it with `hr/contracts/end` first) or the contract number already exists.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Hr::Types::ContractsCreateHrRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Hr::Types::ContractsCreateHrResponse]
      def contracts_create(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/hr/contracts/create",
          body: Nordlet::Hr::Types::ContractsCreateHrRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Hr::Types::ContractsCreateHrResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Ends a contract on `endDate` with an optional reason. Answers 422 when the end date is before the contract
      # start.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Hr::Types::ContractsEndHrRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Hr::Types::ContractsEndHrResponse]
      def contracts_end(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/hr/contracts/end",
          body: Nordlet::Hr::Types::ContractsEndHrRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Hr::Types::ContractsEndHrResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Lists employment contracts; filterable by `employeeId`, `agreementId`, `status` and `contractNo`, sortable by
      # `startDate` and `contractNo`.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Hr::Types::ContractsListHrRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Hr::Types::ContractsListHrResponse]
      def contracts_list(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/hr/contracts/list",
          body: Nordlet::Hr::Types::ContractsListHrRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Hr::Types::ContractsListHrResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Creates or replaces the leave entitlement of an employee for a year; `usedDays` is kept unless given (0 on a new
      # row) and `remainingDays` is the entitled days less the used ones.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Hr::Types::LeaveBalancesSetHrRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Hr::Types::LeaveBalancesSetHrResponse]
      def leave_balances_set(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/hr/leave-balances/set",
          body: Nordlet::Hr::Types::LeaveBalancesSetHrRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Hr::Types::LeaveBalancesSetHrResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Lists leave balances, narrowed to an employee and/or a year when given, oldest year first.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Hr::Types::LeaveBalancesListHrRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Hr::Types::LeaveBalancesListHrResponse]
      def leave_balances_list(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/hr/leave-balances/list",
          body: Nordlet::Hr::Types::LeaveBalancesListHrRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Hr::Types::LeaveBalancesListHrResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Lists the typed incapacity and unpaid-absence categories supported for the active company country (e.g.
      # employer-paid sick leave, state-paid sick benefit, work-accident sick benefit, maternity/childcare benefits,
      # unpaid leave), with their localized labels, employer pay rate and national filing reporting code.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Hr::Types::IncapacityCertificatesTypesHrRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Hr::Types::IncapacityCertificatesTypesHrResponse]
      def incapacity_certificates_types(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/hr/incapacity-certificates/types",
          body: Nordlet::Hr::Types::IncapacityCertificatesTypesHrRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Hr::Types::IncapacityCertificatesTypesHrResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Records a typed incapacity or absence certificate of an employee. Pass `type` from
      # `hr/incapacity-certificates/types` so payroll, termination calculations, tax returns (such as HU 2608M-08 /
      # 2708M-08 rows 526-538) and employment certificates classify it accurately; `reason` is an optional
      # human-readable note. Answers 422 when `toDate` is before `fromDate` or `type` is not valid for the company
      # country.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Hr::Types::IncapacityCertificatesCreateHrRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Hr::Types::IncapacityCertificatesCreateHrResponse]
      def incapacity_certificates_create(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/hr/incapacity-certificates/create",
          body: Nordlet::Hr::Types::IncapacityCertificatesCreateHrRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Hr::Types::IncapacityCertificatesCreateHrResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Updates an existing incapacity certificate (for example to set its `type` from
      # `hr/incapacity-certificates/types` or adjust its dates). Answers 404 when not found and 422 when `toDate` is
      # before `fromDate` or `type` is not valid for the company country.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Hr::Types::IncapacityCertificatesUpdateHrRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Hr::Types::IncapacityCertificatesUpdateHrResponse]
      def incapacity_certificates_update(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/hr/incapacity-certificates/update",
          body: Nordlet::Hr::Types::IncapacityCertificatesUpdateHrRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Hr::Types::IncapacityCertificatesUpdateHrResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Deletes an incapacity certificate.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Hr::Types::IncapacityCertificatesDeleteHrRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Hr::Types::IncapacityCertificatesDeleteHrResponse]
      def incapacity_certificates_delete(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/hr/incapacity-certificates/delete",
          body: Nordlet::Hr::Types::IncapacityCertificatesDeleteHrRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Hr::Types::IncapacityCertificatesDeleteHrResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Lists incapacity certificates; filterable by `employeeId`, `number` and `type`, sortable by `fromDate` and
      # `number`.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Hr::Types::IncapacityCertificatesListHrRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Hr::Types::IncapacityCertificatesListHrResponse]
      def incapacity_certificates_list(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/hr/incapacity-certificates/list",
          body: Nordlet::Hr::Types::IncapacityCertificatesListHrRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Hr::Types::IncapacityCertificatesListHrResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Adds the company's daily per diem rate for a destination country from `validFrom`; `hr/business-trips/create`
      # takes the latest rate valid on the trip's start date. Answers 409 when a rate for that country already starts on
      # that date.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Hr::Types::PerDiemRatesCreateHrRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Hr::Types::PerDiemRatesCreateHrResponse]
      def per_diem_rates_create(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/hr/per-diem-rates/create",
          body: Nordlet::Hr::Types::PerDiemRatesCreateHrRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Hr::Types::PerDiemRatesCreateHrResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Lists per diem rates; filterable by `countryCode`, sortable by `countryCode`, `validFrom` and `dailyAmount`.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Hr::Types::PerDiemRatesListHrRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Hr::Types::PerDiemRatesListHrResponse]
      def per_diem_rates_list(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/hr/per-diem-rates/list",
          body: Nordlet::Hr::Types::PerDiemRatesListHrRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Hr::Types::PerDiemRatesListHrResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Deletes a per diem rate.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Hr::Types::PerDiemRatesDeleteHrRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Hr::Types::PerDiemRatesDeleteHrResponse]
      def per_diem_rates_delete(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/hr/per-diem-rates/delete",
          body: Nordlet::Hr::Types::PerDiemRatesDeleteHrRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Hr::Types::PerDiemRatesDeleteHrResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Stores the trip as a draft with `days` counted as calendar days, both ends included, and `perDiemAmount` as the
      # days times the company's rate for the destination valid on the start date (`hr/per-diem-rates/create`). Answers
      # 422 when the trip ends before it starts or no rate covers the destination on that date, and 409 when the
      # employee already has a trip overlapping the dates.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Hr::Types::BusinessTripsCreateHrRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Hr::Types::BusinessTripsCreateHrResponse]
      def business_trips_create(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/hr/business-trips/create",
          body: Nordlet::Hr::Types::BusinessTripsCreateHrRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Hr::Types::BusinessTripsCreateHrResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Reads one business trip.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Hr::Types::BusinessTripsGetHrRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Hr::Types::BusinessTripsGetHrResponse]
      def business_trips_get(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/hr/business-trips/get",
          body: Nordlet::Hr::Types::BusinessTripsGetHrRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Hr::Types::BusinessTripsGetHrResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Lists business trips; filterable by `employeeId`, `status`, `payrollRunId` and `purpose`, sortable by
      # `startDate`, `employeeName` (the first and last name of the employee), `destinationCountryCode`, `purpose`,
      # `perDiemAmount` and `status`.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Hr::Types::BusinessTripsListHrRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Hr::Types::BusinessTripsListHrResponse]
      def business_trips_list(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/hr/business-trips/list",
          body: Nordlet::Hr::Types::BusinessTripsListHrRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Hr::Types::BusinessTripsListHrResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Sets the trip's status to `approved`. `payroll/runs/create` without explicit lines adds the per diem of every
      # approved trip ending in the run month as an untaxed addition and sets the trip's `payrollRunId`; reversing or
      # cancelling the run releases the trip again. Answers 409 when the trip is not a draft.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Hr::Types::BusinessTripsApproveHrRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Hr::Types::BusinessTripsApproveHrResponse]
      def business_trips_approve(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/hr/business-trips/approve",
          body: Nordlet::Hr::Types::BusinessTripsApproveHrRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Hr::Types::BusinessTripsApproveHrResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Deletes a draft trip; answers 409 when the trip is not a draft.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Hr::Types::BusinessTripsDeleteHrRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Hr::Types::BusinessTripsDeleteHrResponse]
      def business_trips_delete(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/hr/business-trips/delete",
          body: Nordlet::Hr::Types::BusinessTripsDeleteHrRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Hr::Types::BusinessTripsDeleteHrResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Adds an education, qualification, certificate or training record to an employee, optionally linked to one of the
      # company's uploaded files (`fileId`).
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Hr::Types::EmployeesRecordsCreateHrRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Hr::Types::EmployeesRecordsCreateHrResponse]
      def employees_records_create(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/hr/employees/records/create",
          body: Nordlet::Hr::Types::EmployeesRecordsCreateHrRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Hr::Types::EmployeesRecordsCreateHrResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Changes the given fields of an employee record; `issuedAt`, `validUntil` and `fileId` can be cleared with null.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Hr::Types::EmployeesRecordsUpdateHrRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Hr::Types::EmployeesRecordsUpdateHrResponse]
      def employees_records_update(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/hr/employees/records/update",
          body: Nordlet::Hr::Types::EmployeesRecordsUpdateHrRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Hr::Types::EmployeesRecordsUpdateHrResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Deletes an employee record.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Hr::Types::EmployeesRecordsDeleteHrRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Hr::Types::EmployeesRecordsDeleteHrResponse]
      def employees_records_delete(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/hr/employees/records/delete",
          body: Nordlet::Hr::Types::EmployeesRecordsDeleteHrRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Hr::Types::EmployeesRecordsDeleteHrResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Lists employee records; filterable by `employeeId`, `type` and `title`, sortable by `createdAt` and `issuedAt`.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Hr::Types::EmployeesRecordsListHrRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Hr::Types::EmployeesRecordsListHrResponse]
      def employees_records_list(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/hr/employees/records/list",
          body: Nordlet::Hr::Types::EmployeesRecordsListHrRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Hr::Types::EmployeesRecordsListHrResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Lists the files uploaded against an employee, newest first.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Hr::Types::EmployeesAttachmentsListHrRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Hr::Types::EmployeesAttachmentsListHrResponse]
      def employees_attachments_list(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/hr/employees/attachments/list",
          body: Nordlet::Hr::Types::EmployeesAttachmentsListHrRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Hr::Types::EmployeesAttachmentsListHrResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Builds the timesheet of the month for every employee with a contract in it, or for one employee with
      # `employeeId`, replacing any existing timesheet: the Monday to Friday days within the contract get the contract's
      # daily hours (its weekly hours over five), and the public holidays of the company's country (of its region, from
      # the address `subdivision`, where they differ) are `holiday` days with 0 hours. Answers 422 when no contract
      # covers the month.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Hr::Types::TimesheetsGenerateHrRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Hr::Types::TimesheetsGenerateHrResponse]
      def timesheets_generate(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/hr/timesheets/generate",
          body: Nordlet::Hr::Types::TimesheetsGenerateHrRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Hr::Types::TimesheetsGenerateHrResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Creates or replaces the timesheet of an employee for a month from the given days; `workedDays` and `workedHours`
      # count the `work` and `business_trip` days with hours. Answers 422 for a day outside the month, a day given twice
      # or more than 24 hours in a day. `payroll/runs/create` reads the timesheets of the months a run's period touches
      # for the paid days, the days worked and the business-trip days of the period.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Hr::Types::TimesheetsUpsertHrRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Hr::Types::TimesheetsUpsertHrResponse]
      def timesheets_upsert(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/hr/timesheets/upsert",
          body: Nordlet::Hr::Types::TimesheetsUpsertHrRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Hr::Types::TimesheetsUpsertHrResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Reads the timesheet of an employee for a month.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Hr::Types::TimesheetsGetHrRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Hr::Types::TimesheetsGetHrResponse]
      def timesheets_get(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/hr/timesheets/get",
          body: Nordlet::Hr::Types::TimesheetsGetHrRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Hr::Types::TimesheetsGetHrResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Lists the timesheets of a month, ordered by employee name.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Hr::Types::TimesheetsListHrRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Hr::Types::TimesheetsListHrResponse]
      def timesheets_list(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/hr/timesheets/list",
          body: Nordlet::Hr::Types::TimesheetsListHrRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Hr::Types::TimesheetsListHrResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Deletes a timesheet.
      #
      # @param request_options [Hash]
      # @param params [Nordlet::Hr::Types::TimesheetsDeleteHrRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @return [Nordlet::Hr::Types::TimesheetsDeleteHrResponse]
      def timesheets_delete(request_options: {}, **params)
        params = Nordlet::Internal::Types::Utils.normalize_keys(params)
        request = Nordlet::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/hr/timesheets/delete",
          body: Nordlet::Hr::Types::TimesheetsDeleteHrRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Nordlet::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Nordlet::Hr::Types::TimesheetsDeleteHrResponse.load(response.body)
        else
          error_class = Nordlet::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end
    end
  end
end
