require 'rails_helper'

RSpec.describe "DealerOffers", type: :request do
  describe "POST /dealer_offers/:quote_request_id/dealer_offers" do
    let!(:dealer) { create(:user, role: :dealer) }
    let(:quote_request) { create(:quote_request) }
    let(:params) do
      { price_pence: 1000 }
    end

    context "valid price offer" do
      it "returns 201" do
        expect { post quote_request_dealer_offers_path(quote_request), params: params }.to change(DealerOffer, :count).by(1)

        expect(response).to have_http_status(:created)
      end
    end
  end
end
