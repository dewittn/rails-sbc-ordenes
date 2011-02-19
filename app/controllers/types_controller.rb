class TypesController < ApplicationController
  def index
    @types = Type.all
  end

  def new
    @type = Type.new()
  end

  def create
    @type = Type.new(params[:type])
    if @type.save
      flash[:notice] = "Successfully created..."
      redirect_to(types_path())
    else
      render :action => "new"
    end
  end

  def edit
    @type = Type.find(params[:id])
  end

  def update
    @type = Type.find(params[:id])
    @type.update_attributes(params[:type])
    redirect_to(types_path())
  end

  def destroy
    Type.destroy(params[:id])
    redirect_to(types_path)
  end

end
