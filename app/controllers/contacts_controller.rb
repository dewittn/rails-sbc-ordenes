class ContactsController < ApplicationController
  def index
    @contacts = Contact.all
  end

  def show
    @contact = Contact.find(params[:id])
    @orders = @contact.orders
  end

  def new
    @business = Business.find(params[:business_id])
    @contact = @business.contacts.new
  end

  def create
    @contact = Contact.new(params[:contact])
    if @contact.save
      flash[:notice] = "Successfully created..."
      redirect_to(business_path(@contact.business_id))
    else
      render :action => "new"
    end
  end

  def edit
    @contact = Contact.find(params[:id])
  end

  def update
    @contact = Contact.find(params[:id])
    if @contact.update_attributes(params[:contact]) 
      flash[:notice] = "Successfully updated..."
      redirect_to(contact_path(@contact))
    else
      render(:action => "edit")
    end
  end

  def delete
    Contact.destory(params[:id])
  end

end
