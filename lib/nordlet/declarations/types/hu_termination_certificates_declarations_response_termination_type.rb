# frozen_string_literal: true

module Nordlet
  module Declarations
    module Types
      module HuTerminationCertificatesDeclarationsResponseTerminationType
        extend Nordlet::Internal::Types::Enum

        EMPLOYER_NOTICE = "employer_notice"
        EMPLOYEE_NOTICE = "employee_notice"
        MUTUAL_AGREEMENT = "mutual_agreement"
        IMMEDIATE = "immediate"
        FIXED_TERM_EXPIRY = "fixed_term_expiry"
      end
    end
  end
end
