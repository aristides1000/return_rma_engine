# frozen_string_literal: true

require 'bigdecimal'

# Calculates RMA return shipping deductions and net refund amounts.
module ReturnRmaEngine
  class InvalidRefundError < StandardError; end

  def self.calculate_refund(order_total:, return_label_fee: '0', restocking_rate: '0')
    total = BigDecimal(order_total.to_s)
    label_fee = BigDecimal(return_label_fee.to_s)
    rate = BigDecimal(restocking_rate.to_s)
    raise InvalidRefundError, 'Order total must be positive' if total <= 0

    restocking = (total * rate).round(2)
    net = [total - label_fee - restocking, BigDecimal('0.00')].max.round(2)
    { refund_amount: net, label_fee: label_fee.round(2), restocking_fee: restocking, state: :approved }
  end
end
