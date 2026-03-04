require 'rails_helper'

RSpec.describe "QuoteRequests", type: :request do
  describe "POST /quote_requests" do
    let(:car) { create(:car) }
    let(:params) do
      { car_id: car.id }
    end
    context "post with car id" do
      it "returns 200" do
        post "/quote_requests", params: params

        expect(response).to have_http_status(:ok)
      end
    end
  end
end
