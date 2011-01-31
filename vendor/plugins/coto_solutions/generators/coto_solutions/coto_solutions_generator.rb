class CotoSolutionsGenerator < Rails::Generator::NamedBase
  def manifest
    record do |m|
      # m.class_collisions "#{class_name}Controller", "#{class_name}ControllerTest", "#{class_name}Helper", "#{class_name}HelperTest"

      # Directories
      m.directory File.join('public/sytlesheets/', "sass")
      m.directory File.join('config/', "initializers")
      
      # Sass default files
      m.file "sass/application.sass", "public/stylesheets/application.sass"
      m.file "sass/coto_color.sass", "public/stylesheets/coto_color.sass"
      m.file "sass/coto_layout.sass", "public/stylesheets/coto_layout.sass"
      m.file "sass/will_paginate.sass", "public/stylesheets/will_paginate.sass"
      
      # Aplication layout
      m.file "application.html.haml", "app/views/layouts/application.html.haml"
      
      # Config files
      m.template "app.yml", "config/app.yml"
      m.template "deploy.rb", "config/deploy.rb"
            
      # Initializers
      m.file "coto.rb", "config/initializers/coto.rb"
      m.file "email.rb", "config/initializers/email.rb"
      
    end
  end
end