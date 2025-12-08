class ContactsController < ApplicationController
  before_action :set_contact, only: [:show, :edit, :update, :destroy]

  def index
    @contacts = Contact.all
  end

  def show
    @orders = @contact.orders
  end

  def new
    @business = Business.find(params[:business_id])
    @contact = @business.contacts.build
  end

  def create
    @contact = Contact.new(contact_params)
    if @contact.save
      flash[:notice] = "Successfully created..."
      redirect_to business_path(@contact.business_id)
    else
      @business = Business.find(contact_params[:business_id])
      render :new
    end
  end

  def edit
  end

  def update
    if @contact.update(contact_params)
      flash[:notice] = "Successfully updated..."
      redirect_to contact_path(@contact)
    else
      render :edit
    end
  end

  def destroy
    @contact.destroy
    redirect_to contacts_path
  end

  private

  def set_contact
    @contact = Contact.find(params[:id])
  end

  def contact_params
    params.require(:contact).permit(:name, :tel, :business_id)
  end
end
