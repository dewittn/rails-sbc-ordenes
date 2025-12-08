class OrdersController < ApplicationController
  before_action :set_order, only: [:show, :edit, :update, :destroy]

  def index
    @business = Business.find(params[:business_id])
    @orders = @business.orders
    @letters = Letter.all
  end

  def show
  end

  def new
    @contact = Contact.find(params[:contact_id])
    @order = @contact.orders.build
    @types = Type.all.map { |t| [t.name, t.id] }
  end

  def create
    @contact = Contact.find(params[:contact_id])
    @order = @contact.orders.build(order_params)
    if @order.save
      flash[:notice] = "Successfully created..."
      redirect_to business_path(@contact.business)
    else
      @types = Type.all.map { |t| [t.name, t.id] }
      render :new
    end
  end

  def edit
    @contact = @order.contact
    @types = Type.all.map { |t| [t.name, t.id] }
  end

  def update
    if @order.update(order_params)
      flash[:notice] = "Order updated.."
      redirect_to order_path(@order)
    else
      @contact = @order.contact
      @types = Type.all.map { |t| [t.name, t.id] }
      render :edit
    end
  end

  def destroy
    @order.destroy
    redirect_to orders_path
  end

  private

  def set_order
    @order = Order.find(params[:id])
  end

  def order_params
    params.require(:order).permit(:number, :urgent, :due, :type_id, :notes, :image, :design)
  end
end
