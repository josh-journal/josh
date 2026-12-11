require_relative "boot"
require_relative "../lib/josh_trial"

require "rails/all"

# Require the gems listed in Gemfile, including any gems
# you've limited to :test, :development, or :production.
Bundler.require(*Rails.groups)

module Josh
  class Application < Rails::Application
    # Initialize configuration defaults for originally generated Rails version.
    config.load_defaults 7.2

    # Please, add to the `ignore` list any other `lib` subdirectories that do
    # not contain `.rb` files, or that should not be reloaded or eager loaded.
    # Common ones are `templates`, `generators`, or `middleware`, for example.
    config.autoload_lib(ignore: %w[assets tasks])

    # Configuration for the application, engines, and railties goes here.
    #
    # These settings can be overridden in specific environments using the files
    # in config/environments, which are processed later.
    #
    # config.time_zone = "Central Time (US & Canada)"
    # config.eager_load_paths << Rails.root.join("extras")

    attr_accessor :settings
    self.settings = YAML.load_file(Rails.root.join("config/settings-#{Rails.env}.yml")).with_indifferent_access
    self.settings[:url] = ENV["JOSH_SITE_URL"] if ENV["JOSH_SITE_URL"].present?
    # Public contact channels and documentation location, set per deployment.
    self.settings[:contact_email] = ENV["JOSH_CONTACT_EMAIL"] if ENV["JOSH_CONTACT_EMAIL"].present?
    self.settings[:interest_form_url] = ENV["JOSH_INTEREST_FORM_URL"] if ENV["JOSH_INTEREST_FORM_URL"].present?
    self.settings[:docs_url] = ENV["JOSH_DOCS_URL"] if ENV["JOSH_DOCS_URL"].present?
    self.settings[:bot_username] = ENV["JOSH_BOT_USERNAME"] if ENV["JOSH_BOT_USERNAME"].present?
    config.hosts << URI.parse(ENV.fetch("JOSH_SITE_URL")).host if Rails.env.production? && ENV["JOSH_SITE_URL"].present?

    JoshTrial.validate!
    if JoshTrial.enabled?
      self.settings[:submissions_open] = true
      self.settings[:reviews] = "trial/local" if JoshTrial.simulated?
      self.settings[:reviews] = ENV.fetch("JOSH_TRIAL_REVIEWS_REPOSITORY") if JoshTrial.integrated?
      self.settings[:papers_repo] = ENV.fetch("JOSH_TRIAL_PAPERS_REPOSITORY") if JoshTrial.integrated?
      config.middleware.insert_before ActionDispatch::Static, JoshTrial::BasicAuth, "JOSH test environment" do |username, password|
        JoshTrial.authenticate(username, password)
      end
    end

    config.assets.precompile += %w(*.svg *.eot *.woff *.ttf)
  end
end
