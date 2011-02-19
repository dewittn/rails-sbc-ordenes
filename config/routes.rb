ActionController::Routing::Routes.draw do |map|  
  map.resources :letters#, :only => :show
  map.resources :types
  map.resources :businesses do |businesses|
   businesses.resources :contacts, :shallow => true
   businesses.resources :orders, :shallow => true
  end
  map.resources :contacts, :has_many => :orders

  map.root :controller => "businesses"
end
