# frozen_string_literal: true

module Nordlet
  module Declarations
    module Types
      class HuTerminationCertificatesDeclarationsResponse < Internal::Types::Model
        field :issued_on, -> { String }, optional: false, nullable: false, api_name: "issuedOn"

        field :tax_year, -> { Integer }, optional: false, nullable: false, api_name: "taxYear"

        field :termination_date, -> { String }, optional: false, nullable: false, api_name: "terminationDate"

        field :termination_type, -> { Nordlet::Declarations::Types::HuTerminationCertificatesDeclarationsResponseTerminationType }, optional: false, nullable: false, api_name: "terminationType"

        field :termination_ground_label, -> { String }, optional: false, nullable: false, api_name: "terminationGroundLabel"

        field :foglalkoztatasi_igazolas, -> { Nordlet::Declarations::Types::HuTerminationCertificatesDeclarationsResponseFoglalkoztatasiIgazolas }, optional: false, nullable: false, api_name: "foglalkoztatasiIgazolas"

        field :nav_adatlap, -> { Nordlet::Declarations::Types::HuTerminationCertificatesDeclarationsResponseNavAdatlap }, optional: false, nullable: false, api_name: "navAdatlap"

        field :szabadsag_elszamolas, -> { Nordlet::Declarations::Types::HuTerminationCertificatesDeclarationsResponseSzabadsagElszamolas }, optional: false, nullable: false, api_name: "szabadsagElszamolas"

        field :jarulek_igazolas, -> { Nordlet::Declarations::Types::HuTerminationCertificatesDeclarationsResponseJarulekIgazolas }, optional: false, nullable: false, api_name: "jarulekIgazolas"

        field :letiltasi_igazolas, -> { Nordlet::Declarations::Types::HuTerminationCertificatesDeclarationsResponseLetiltasiIgazolas }, optional: false, nullable: false, api_name: "letiltasiIgazolas"

        field :tartasi_kotelezettseg_adatlap, -> { Nordlet::Declarations::Types::HuTerminationCertificatesDeclarationsResponseTartasiKotelezettsegAdatlap }, optional: false, nullable: false, api_name: "tartasiKotelezettsegAdatlap"

        field :html, -> { String }, optional: true, nullable: false

        field :warnings, -> { Internal::Types::Array[String] }, optional: false, nullable: false

        field :source, -> { String }, optional: false, nullable: false
      end
    end
  end
end
