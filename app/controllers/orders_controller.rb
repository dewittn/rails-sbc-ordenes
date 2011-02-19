class OrdersController < ApplicationController
  def index
    @business = Business.find(params[:business_id])
    @orders = @business.orders.all
    @letters = Letter.all
  end

  def show
    @order = Order.find(params[:id])
  end

  def new
    @contact = Contact.find(params[:contact_id])
    @order = @contact.orders.new()
    @types = Type.all.collect {|p| [ p.name, p.id ] }
  end

  def create
    @contact = Contact.find(params[:contact_id])
    @order = @contact.orders.new(params[:order])
    if @order.save
      flash[:notice] = "Successfully created..."
      redirect_to(business_path(@contact.business))
    else
      render :action => "new"
    end
  end

  def edit
    @order = Order.find(params[:id])
    @contact = @order.contact
    @types = Type.all.collect {|p| [ p.name, p.id ] }
  end

  def update
    @order = Order.find(params[:id])
    if @order.update_attributes(params[:order])
      flash[:notice] = "Order updated.."
      redirect_to(order_path(@order))
    else
      render :action => "edit"
    end
  end

  def delete
  end

end
