class Api::TradesController < ApplicationController
  def index
    trades = TradeOffer.where(receiver: current_user).pending
    render json: trades
  end

  def create
    trade = TradeOffer.new(trade_params.merge(sender: current_user, status: "pending"))
    if trade.save
      render json: trade, status: :created
    else
      render json: { errors: trade.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def update
    trade = TradeOffer.find(params[:id])
    unless trade.receiver == current_user || trade.sender == current_user
      return render json: { error: "Forbidden" }, status: :forbidden
    end
    if trade.update(status: params[:status])
      render json: trade
    else
      render json: { errors: trade.errors.full_messages }, status: :unprocessable_entity
    end
  end

  private

  def trade_params
    params.permit(:receiver_id, :sender_gold, :receiver_gold, :message,
                  sender_items: {}, receiver_items: {})
  end
end
