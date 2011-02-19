APP_CONFIG = YAML.load_file("#{RAILS_ROOT}/config/app.yml")[RAILS_ENV]
Time::DATE_FORMATS[:mm_dd_yy] = "%m/%d/%y"
Time::DATE_FORMATS[:mm_yy] = "%m/%y"