class BusinessesController < ApplicationController
  def index
    @letters = Letter.all 
    @orders = Order.all(:limit => 5, :order => 'created_at DESC')
  end
  
  def new
    @business = Business.new
  end
  
  def create
    @business = Business.new(params[:business])
    @business.save ? redirect_to(business_path(@business)) : render(:action => :new)
  end
  
  def show
    @business = Business.find(params[:id])
    @orders = @business.orders.all(:limit => 5, :order => 'created_at DESC')
    @letters = Letter.all
  end
end