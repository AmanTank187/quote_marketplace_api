require 'rails_helper'

RSpec.describe DealerOffer, type: :model do
  let(:model) { FactoryBot.build(:dealer_offer, price_pence: price) }
  let(:price) { 100 }
  describe "validations" do
    context "when price_pence is 0" do
      let(:price) { 0 }
      it "it is invalid" do
        expect(model).to be_invalid
      end
    end
  end
end
