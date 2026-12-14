# frozen_string_literal: true

RSpec.shared_context 'with RMA order data' do
  let(:rma_input) { { order_total: '500.00', return_label_fee: '45.00', restocking_rate: '0.05' } }
end
