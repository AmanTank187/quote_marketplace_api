require 'rails_helper'

RSpec.describe User, type: :model do
  let(:model) { build(:user, name: name, role: role) }
  let(:name) { "Aman" }
  let(:role) { :buyer }
  describe "validations" do
    context "when attributes are valid" do
      it "is valid" do
        expect(model).to be_valid
      end
    end

    context "name is missing" do
      let(:name) { nil }
      it "is invalid" do
        expect(model).to be_invalid
      end
    end

    context "role is missing" do
      let(:role) { nil }
      it "is invalid" do
        expect(model).to be_invalid
      end
    end
  end
end
