# frozen_string_literal: true

module Nordlet
  module Ledger
    module Types
      module PostingRulesUpdateLedgerRequestRulesItemKey
        extend Nordlet::Internal::Types::Enum

        SALES_RECEIVABLE = "sales.receivable"
        SALES_REVENUE_PRODUCTS = "sales.revenueProducts"
        SALES_REVENUE_SERVICES = "sales.revenueServices"
        SALES_VAT_PAYABLE = "sales.vatPayable"
        SALES_OSS_VAT_PAYABLE = "sales.ossVatPayable"
        SALES_ADVANCES_RECEIVED = "sales.advancesReceived"
        PURCHASES_PAYABLES = "purchases.payables"
        PURCHASES_ADVANCES_PAID = "purchases.advancesPaid"
        PURCHASES_VAT_RECEIVABLE = "purchases.vatReceivable"
        PURCHASES_GOODS_FOR_RESALE = "purchases.goodsForResale"
        PURCHASES_DEFAULT_EXPENSE = "purchases.defaultExpense"
        PURCHASES_PREPAID_EXPENSES = "purchases.prepaidExpenses"
        INVENTORY_COGS = "inventory.cogs"
        INVENTORY_STOCK = "inventory.stock"
        PRODUCTION_LABOR_APPLIED = "production.laborApplied"
        PRODUCTION_SCRAP = "production.scrap"
        POS_CASH_SHORTAGE = "pos.cashShortage"
        POS_CASH_SURPLUS = "pos.cashSurplus"
        BANK_FX_GAIN = "bank.fxGain"
        BANK_FX_LOSS = "bank.fxLoss"
        BANK_FX_UNREALISED_GAIN = "bank.fxUnrealisedGain"
        BANK_FX_UNREALISED_LOSS = "bank.fxUnrealisedLoss"
        TAX_CORPORATE_EXPENSE = "tax.corporateExpense"
        TAX_CORPORATE_PAYABLE = "tax.corporatePayable"
        BANK_PAYMENT_DIFFERENCE_GAIN = "bank.paymentDifferenceGain"
        BANK_PAYMENT_DIFFERENCE_LOSS = "bank.paymentDifferenceLoss"
        BANK_FEES = "bank.fees"
        BANK_CARD_PAYMENTS = "bank.cardPayments"
        BANK_TOP_UPS = "bank.topUps"
        SETTLEMENTS_FEES = "settlements.fees"
        SETTLEMENTS_COMMISSION_REVENUE = "settlements.commissionRevenue"
        SETTLEMENTS_SELLER_PAYABLE = "settlements.sellerPayable"
        SETTLEMENTS_SUSPENSE = "settlements.suspense"
        REVENUE_DEFERRED_INCOME = "revenue.deferredIncome"
        REVENUE_CONTRACT_ASSET = "revenue.contractAsset"
        REVENUE_REFUND_LIABILITY = "revenue.refundLiability"
        ASSETS_DISPOSAL_GAIN = "assets.disposalGain"
        ASSETS_DISPOSAL_LOSS = "assets.disposalLoss"
        ASSETS_DISPOSAL_PROCEEDS = "assets.disposalProceeds"
        CASH_ADVANCES = "cash.advances"
        SECURITIES_INVESTMENTS = "securities.investments"
        SECURITIES_GAIN = "securities.gain"
        SECURITIES_LOSS = "securities.loss"
        SECURITIES_DIVIDEND_INCOME = "securities.dividendIncome"
        SECURITIES_WITHHOLDING_TAX = "securities.withholdingTax"
        SECURITIES_INTEREST_INCOME = "securities.interestIncome"
        SECURITIES_INTEREST_EXPENSE = "securities.interestExpense"
        SECURITIES_FEES = "securities.fees"
        CLOSING_RETAINED_EARNINGS = "closing.retainedEarnings"
      end
    end
  end
end
