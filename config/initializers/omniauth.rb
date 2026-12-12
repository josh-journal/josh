require 'omniauth-orcid'

Rails.application.config.middleware.use OmniAuth::Builder do

  environment = defined?(Rails) ? Rails.env : ENV["RACK_ENV"]
  path = File.join(Rails.root, "config", "orcid.yml")
  settings = YAML.load(ERB.new(File.new(path).read).result)[environment]

  # Make parameters available elsewhere in the app
  Rails.configuration.orcid = settings

  # Initialize the OAuth connection
  unless JoshTrial.simulated?
    OmniAuth.config.full_host = ENV["JOSH_SITE_URL"] if JoshTrial.integrated? && ENV["JOSH_SITE_URL"].present?
    client_id = JoshTrial.integrated? ? ENV.fetch("ORCID_KEY") : settings['client_id']
    client_secret = JoshTrial.integrated? ? ENV.fetch("ORCID_SECRET") : settings['client_secret']
    provider :orcid, client_id, client_secret,
    sandbox: JoshTrial.orcid_sandbox?,
    authorize_params: {
      scope: '/authenticate'
    },
    client_options: {
      site: settings['site'],
      authorize_url: settings['authorize_url'],
      token_url: settings['token_url']
    }
  end
end
