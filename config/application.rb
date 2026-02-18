require_relative "boot"

require "rails/all"

# Require the gems listed in Gemfile, including any gems
# you've limited to :test, :development, or :production.
Bundler.require(*Rails.groups)

module Dejmo
  class Application < Rails::Application
config.load_defaults 8.0

# Autoload lib
config.autoload_lib(ignore: %w[assets tasks])

# ✅ Load all locale files (including sl.yml)
config.i18n.load_path += Dir[
Rails.root.join("config", "locales", "**", "*.{rb,yml}")
]

    # ✅ Default language
    config.i18n.default_locale = :en
  end
end
