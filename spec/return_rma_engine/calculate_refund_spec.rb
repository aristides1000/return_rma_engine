# frozen_string_literal: true

require 'spec_helper'

RSpec.describe ReturnRmaEngine, '.calculate_refund' do
  include_context 'with RMA order data'

  it 'subtracts label fee and restocking percentage accurately' do
    result = described_class.calculate_refund(**rma_input)

    expect(result[:refund_amount]).to eq(BigDecimal('430.00'))
  end

  it 'raises InvalidRefundError when order total is zero or negative' do
    expect { described_class.calculate_refund(order_total: '0') }.to raise_error(ReturnRmaEngine::InvalidRefundError)
  end
end
