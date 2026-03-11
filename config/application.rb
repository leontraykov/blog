require_relative "boot"

require "rails/all"

# Require the gems listed in Gemfile, including any gems
# you've limited to :test, :development, or :production.
Bundler.require(*Rails.groups)

module Cft
  class Application < Rails::Application
    # Initialize configuration defaults for originally generated Rails version.
    config.load_defaults 8.1

    # Please, add to the `ignore` list any other `lib` subdirectories that do
    # not contain `.rb` files, or that should not be reloaded or eager loaded.
    # Common ones are `templates`, `generators`, or `middleware`, for example.
    config.autoload_lib(ignore: %w[assets tasks])

    config.i18n.available_locales = [ :en, :es, :ru, :de, :fr ]
    config.i18n.default_locale = :en

    # Configuration for the application, engines, and railties goes here.
    #
    # These settings can be overridden in specific environments using the files
    # in config/environments, which are processed later.
    #
    config.time_zone = "America/Santo_Domingo"
    config.active_record.default_timezone = :local
    # config.eager_load_paths << Rails.root.join("extras")

    config.middleware.use Rack::Deflater

    config.action_dispatch.default_headers.merge!(
      {
        "Permissions-Policy" => [
          "geolocation=()",
          "camera=()",
          "microphone=()",
          "payment=()",
          "usb=()",
          "bluetooth=()",
          "accelerometer=()",
          "gyroscope=()",
          "magnetometer=()",
          "fullscreen=(self)",
          "interest-cohort=()"
        ].join(", ")
      }
    )
  end
end
