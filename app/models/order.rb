class Order < ActiveRecord::Base
  belongs_to :contact, :include => :business
  belongs_to :type
  
  validates_presence_of :number
end
