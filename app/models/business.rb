class Business < ActiveRecord::Base
  has_many :contacts, dependent: :destroy
  has_many :orders, through: :contacts

  validates :name, presence: true, uniqueness: { message: "must be unique" }
  validates :address, presence: true
end
