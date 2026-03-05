require 'rails_helper'

RSpec.describe "QuoteRequests", type: :request do
  describe "POST /quote_requests" do
    let!(:user) { create(:user) }
    # this is like a before action, if you want the object to exist before test run
    let(:car) { create(:car) }
    let(:params) do
      { car_id: car.id }
    end
    context "post with car id" do
      it "returns 201" do
        expect { post "/quote_requests", params: params }.to change(QuoteRequest, :count).by(1)

        expect(response).to have_http_status(:created)
        body = JSON.parse(response.body)
        expect(body["car_id"]).to eq(car.id)
        expect(body["buyer_id"]).to eq(user.id)
      end
    end

    context "post with invalid car id" do
      it "returns 422" do
        post "/quote_requests", params: { car_id: 999 }
        expect(response).to have_http_status(:unprocessable_entity)
        body = JSON.parse(response.body)
        expect(body["errors"]).to include("Car must exist")
      end
    end
  end
end
