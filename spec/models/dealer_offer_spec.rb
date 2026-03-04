require 'rails_helper'

RSpec.describe DealerOffer, type: :model do
  let(:model) { FactoryBot.build(:dealer_offer, price_pence: price, dealer: user) }
  let(:price) { 100 }
  let(:user) { FactoryBot.create(:user, role: :dealer) }
  describe "validations" do
    context "when price_pence is 0" do
      let(:price) { 0 }
      it "it is invalid" do
        expect(model).to be_invalid
      end
    end

    context "when dealer offer is provided by a user" do
      let(:user) { FactoryBot.create(:user, role: :buyer) }
      it "it is invalid" do
        expect(model).to be_invalid
        expect(model.errors[:dealer]).to include("must be a dealer")
      end
    end

    context "a dealer can only make one offer" do
      it "it is invalid" do
        model.save
        duplicate_model = model.dup
        expect(duplicate_model).to be_invalid
      end
    end
  end
end
