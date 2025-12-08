class BusinessesController < ApplicationController
  def index
    @letters = Letter.all
    @orders = Order.order(created_at: :desc).limit(5)
  end

  def new
    @business = Business.new
  end

  def create
    @business = Business.new(business_params)
    if @business.save
      redirect_to business_path(@business)
    else
      render :new
    end
  end

  def show
    @business = Business.find(params[:id])
    @orders = @business.orders.order(created_at: :desc).limit(5)
    @letters = Letter.all
  end

  private

  def business_params
    params.require(:business).permit(:name, :address)
  end
end
