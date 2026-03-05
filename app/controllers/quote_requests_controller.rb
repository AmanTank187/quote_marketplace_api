class QuoteRequestsController < ApplicationController
  before_action :set_user, only: [ :create ]
  rescue_from ActiveRecord::RecordInvalid, with: :invalid_record

  def create
    quote_request = @current_user.quote_requests.create!(quote_request_params)
    render json: {
      id: quote_request.id,
      car_id: quote_request.car_id,
      buyer_id: quote_request.buyer_id
    }, status: :created
  end

  private

  def invalid_record(e)
    render json: { errors: e.record.errors.full_messages }, status: :unprocessable_entity
  end

  def set_user
    @current_user = User.find_by(role: :buyer)
  end

  def quote_request_params
    params.permit(:car_id)
  end
end
