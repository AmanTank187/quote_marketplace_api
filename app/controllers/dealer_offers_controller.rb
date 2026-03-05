class DealerOffersController < ApplicationController
  before_action :set_user, only: [ :create ]
  before_action :set_quote_request, only: [ :create ]
  rescue_from ActiveRecord::RecordInvalid, with: :invalid_record

  def create
    dealer_offer = @current_user.dealer_offers.create!(quote_request: @quote_request, **dealer_offer_params)
    render json: {
      id: dealer_offer.id,
      quote_request_id: dealer_offer.quote_request_id,
      dealer_id: dealer_offer.dealer_id,
      price_pence: dealer_offer.price_pence }, status: :created
  end


  private

  def invalid_record(e)
    render json: { errors: e.record.errors.full_messages }, status: :unprocessable_entity
  end

  def set_user
    @current_user = User.find_by(role: :dealer)
  end

  def set_quote_request
    @quote_request = QuoteRequest.find(params[:quote_request_id])
  end

  def dealer_offer_params
    params.permit(:price_pence)
  end
end
