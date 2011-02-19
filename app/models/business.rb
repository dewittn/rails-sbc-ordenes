class Business < ActiveRecord::Base
  has_many :contacts
  has_many :orders, :through => :contacts
  
  validates_presence_of :name, :address
  validates_uniqueness_of :name, :on => :create, :message => "must be unique"
end
