require "digest"
require "uri"

module JoshTrial
  MODES = %w[off simulated integrated].freeze

  def self.mode
    ENV.fetch("JOSH_TRIAL_MODE", "off")
  end

  def self.enabled?
    mode != "off"
  end

  def self.simulated?
    mode == "simulated"
  end

  def self.integrated?
    mode == "integrated"
  end

  def self.validate!
    raise "Invalid JOSH_TRIAL_MODE: #{mode}" unless MODES.include?(mode)
    return unless enabled?

    %w[JOSH_TRIAL_USERNAME JOSH_TRIAL_PASSWORD].each do |key|
      raise "#{key} is required for test mode" if ENV[key].to_s.empty?
    end

    if integrated?
      %w[ORCID_KEY ORCID_SECRET GH_TOKEN JOSH_TRIAL_REVIEWS_REPOSITORY JOSH_TRIAL_PAPERS_REPOSITORY JOSH_TRIAL_EDITOR_TEAM_ID JOSH_TRIAL_EDITOR_ORCID JOSH_TRIAL_EDITOR_LOGIN].each do |key|
        raise "#{key} is required for integrated test mode" if ENV[key].to_s.empty?
      end
      %w[JOSH_TRIAL_REVIEWS_REPOSITORY JOSH_TRIAL_PAPERS_REPOSITORY].each do |key|
        value = ENV.fetch(key)
        repository = value.split("/").last.to_s
        unless value.match?(/\A[a-zA-Z0-9_.-]+\/[a-zA-Z0-9_.-]+\z/) &&
               !value.downcase.start_with?("openjournals/") &&
               repository.match?(/(?:\A|[-_.])(test|testing|staging|sandbox)(?:\z|[-_.])/i)
          raise "#{key} must name a separate test, testing, staging, or sandbox repository"
        end
      end
      if ENV["JOSH_TRIAL_REVIEWS_REPOSITORY"].casecmp?(ENV["JOSH_TRIAL_PAPERS_REPOSITORY"])
        raise "Review and paper test repositories must be different"
      end
      raise "JOSH_TRIAL_EDITOR_TEAM_ID must be numeric" unless ENV.fetch("JOSH_TRIAL_EDITOR_TEAM_ID").match?(/\A\d+\z/)
      unless ENV.fetch("JOSH_TRIAL_EDITOR_ORCID").match?(/\A\d{4}-\d{4}-\d{4}-\d{3}[\dX]\z/i)
        raise "JOSH_TRIAL_EDITOR_ORCID must be an ORCID Sandbox identifier"
      end
      unless ENV.fetch("JOSH_TRIAL_EDITOR_LOGIN").match?(/\A[a-z\d](?:[a-z\d-]{0,37}[a-z\d])?\z/i)
        raise "JOSH_TRIAL_EDITOR_LOGIN must be a GitHub username"
      end
    end

    return unless Rails.env.production?

    raise "JOSH_TRIAL_PASSWORD must contain at least 16 characters for staging" if ENV.fetch("JOSH_TRIAL_PASSWORD").length < 16
    raise "JOSH_TRIAL_DATABASE_URL is required for staging" if ENV["JOSH_TRIAL_DATABASE_URL"].to_s.empty?
    raise "Do not set DATABASE_URL in staging; use a separate JOSH_TRIAL_DATABASE_URL" if ENV["DATABASE_URL"].present?
    site = URI.parse(ENV.fetch("JOSH_SITE_URL", ""))
    raise "JOSH_SITE_URL must be an HTTPS URL for staging" unless site.is_a?(URI::HTTPS) && site.host.present? && site.userinfo.nil?
    raise "ELASTICSEARCH_URL is required for staging" if ENV["ELASTICSEARCH_URL"].to_s.empty?
    raise "REDIS_URL is required for staging" if ENV["REDIS_URL"].to_s.empty?
  end

  def self.authenticate(username, password)
    username_matches = ActiveSupport::SecurityUtils.secure_compare(
      Digest::SHA256.hexdigest(username), Digest::SHA256.hexdigest(ENV.fetch("JOSH_TRIAL_USERNAME"))
    )
    password_matches = ActiveSupport::SecurityUtils.secure_compare(
      Digest::SHA256.hexdigest(password), Digest::SHA256.hexdigest(ENV.fetch("JOSH_TRIAL_PASSWORD"))
    )
    username_matches & password_matches
  end
end
