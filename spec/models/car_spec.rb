require 'rails_helper'

RSpec.describe Car, type: :model do
  let(:car) { build(:car, make: make, model: model) }
  let(:make) { "BMW" }
  let(:model) { "3 series" }
  describe "validations" do
    context "when attributes are valid" do
      it "is valid" do
        expect(car).to be_valid
      end
    end

    context "make is missing" do
      let(:make) { nil }
      it "is invalid" do
        expect(car).to be_invalid
      end
    end

    context "model is missing" do
      let(:model) { nil }
      it "is invalid" do
        expect(car).to be_invalid
      end
    end
  end
end
