module ApplicationHelper
  # Page title helper - sets the page title in content_for
  def page_title(title = APP_CONFIG['page_title'])
    content_for(:title) { title }
  end

  # App title helper - sets the app title in content_for
  def app_title(title = APP_CONFIG['app_title'])
    content_for(:app_title) { title }
  end

  # Default title fallback
  def default_title
    APP_CONFIG['page_title']
  end

  # Renders button 1 on left of Home button
  def button_1(text, path, options = {})
    content_for(:button1) do
      content_tag(:td) do
        link_to(path, options) do
          content_tag(:div, class: 'three') do
            content_tag(:center, text)
          end
        end
      end
    end
  end

  # Renders button 2 on right of Home button
  def button_2(text, path, options = {})
    content_for(:button2) do
      content_tag(:td) do
        link_to(path, options) do
          content_tag(:div, class: 'three') do
            content_tag(:center, text)
          end
        end
      end
    end
  end

  # Generates links across left side of top bar
  def create_top_links(*controllers)
    controllers.each do |controller|
      content_for :top_link do
        if params[:controller] == controller.downcase
          content_tag(:b, controller.titleize) + "&nbsp;".html_safe
        else
          link_to(controller.titleize, url_for(controller: controller.downcase, action: 'index')) + "&nbsp;".html_safe
        end
      end
    end
  end

  # Error messages helper (replaces deprecated error_messages_for)
  def error_messages_for(object_name)
    object = instance_variable_get("@#{object_name}")
    return ''.html_safe if object.nil? || object.errors.empty?

    render partial: 'shared/error_messages', locals: { object: object }
  end
end
