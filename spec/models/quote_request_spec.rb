require 'rails_helper'

RSpec.describe QuoteRequest, type: :model do
  let(:model) { build(:quote_request, buyer: user) }
  let(:user) { create(:user, role: :buyer) }
  describe "validations" do
    context "when buyer is a dealer" do
      let(:user) { create(:user, role: :dealer) }
      it "it is invalid" do
        expect(model).to be_invalid
        expect(model.errors[:buyer]).to include("must be a buyer")
      end
    end

    context "when attributes are valid" do
      it "is valid" do
        expect(model).to be_valid
      end
    end
  end
end
