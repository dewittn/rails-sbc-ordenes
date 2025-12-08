# Load application configuration
APP_CONFIG = YAML.load_file(Rails.root.join('config', 'app.yml'))[Rails.env]

# Custom date formats
Time::DATE_FORMATS[:mm_dd_yy] = "%m/%d/%y"
Time::DATE_FORMATS[:mm_yy] = "%m/%y"
