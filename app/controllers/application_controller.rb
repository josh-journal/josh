class ApplicationController < ActionController::Base
  include Pagy::Backend
  rescue_from ActiveRecord::RecordNotFound, with: :record_not_found
  rescue_from ArgumentError, with: :bad_request
  rescue_from ActionController::UnfilteredParameters, with: :bad_request

  # Prevent CSRF attacks by raising an exception.
  # For APIs, you may want to use :null_session instead.
  protect_from_forgery with: :exception
  before_action :protect_simulated_integrations

  def require_user
    unless current_user
      flash[:error] = "Please login first"
      if JoshTrial.enabled?
        redirect_to :root
      else
        redirect_back fallback_location: :root
      end
      false # throw :abort
    end
  end

  def require_admin_user
    require_user
    if current_user && !current_user.admin?
      flash[:error] = "You are not permitted to view that page"
      redirect_to(:root)
      false # throw :abort
    end
  end

  def require_editor
    require_user
    if current_user && !current_user.editor?
      flash[:error] = "You are not permitted to view that page"
      redirect_to(:root)
      false # throw :abort
    end
  end

  def require_aeic
    require_user
    if current_user && !current_user.aeic?
      flash[:error] = "You are not permitted to view that page"
      redirect_to(:root)
      false # throw :abort
    end
  end

  def require_complete_profile
    if !current_user.profile_complete?
      redirect_back(notice: "Please add an email address to your account before submitting", fallback_location: root_path)
    end
  end

private

  # Bot actions that publish or retract papers stay disabled in every test mode.
  TRIAL_BLOCKED_DISPATCH_ACTIONS = %w[api_deposit api_retract].freeze

  def protect_simulated_integrations
    return unless JoshTrial.enabled?
    return unless trial_integration_blocked?

    render plain: "This integration is unavailable in test mode.", status: :forbidden
  end

  # The integrated trial (staging) accepts GitHub webhooks and the editorial
  # bot API, which still require GH_SECRET and BOT_SECRET. The simulated trial
  # has no real GitHub repositories, so it accepts neither.
  def trial_integration_blocked?
    return true if controller_name == "onboardings"
    return true if controller_name == "papers" && action_name == "show" && request.format.pdf?
    return false unless controller_name == "dispatch"

    JoshTrial.simulated? || TRIAL_BLOCKED_DISPATCH_ACTIONS.include?(action_name)
  end

  def current_user
    @current_user ||= User.find(session[:user_id]) if session[:user_id]
  end
  helper_method :current_user


  def current_editor
    current_user && current_user.editor?
  end
  helper_method :current_editor

  def record_not_found
    render plain: "404 Not Found", status: 404
  end

  def bad_request
    render plain: "400 Bad Request", status: 400
  end
end
