# Filters added to this controller apply to all controllers in the application.
# Likewise, all the methods added will be available for all controllers.

class ApplicationController < ActionController::Base
  helper :all # include all helpers, all the time
  protect_from_forgery # See ActionController::RequestForgeryProtection for details

  # Scrub sensitive parameters from your log
  # filter_parameter_logging :password
  
  before_filter :set_default_language
  
  private
  
  def set_default_language
    I18n.locale = 'es'#request.headers['HTTP_ACCEPT_LANGUAGE'].split(',')[0].split('-')[0] rescue 'es'
  end
end
