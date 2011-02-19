class Contact < ActiveRecord::Base
  belongs_to :business
  has_many :orders
  validates_presence_of :name, :on => :create, :message => "can't be blank"
  
  accepts_nested_attributes_for :orders
end
