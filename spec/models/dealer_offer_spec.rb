require 'rails_helper'

RSpec.describe DealerOffer, type: :model do
  let(:model) { described_class.new() }
  describe "validations" do
    context "when price_pence is 0" do
      it "it is invalid" do
      end
    end
  end
end
