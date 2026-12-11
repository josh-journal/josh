class InterestsController < ApplicationController
  # Requests arrive through the Cloudflare Tunnel, so the client address is in
  # CF-Connecting-IP; the app is not reachable by any other route.
  rate_limit to: 5, within: 10.minutes, only: :create,
             by: -> { request.headers["CF-Connecting-IP"].presence || request.remote_ip },
             with: -> { redirect_to get_involved_path, flash: { error: "Too many messages. Please try again later." } }

  before_action :require_form_enabled

  def new
    @interest = InterestExpression.new(role: params[:role].presence_in(InterestExpression::ROLES.keys))
  end

  def create
    @interest = InterestExpression.new(interest_params)

    if @interest.spam?
      redirect_to get_involved_path(sent: 1)
    elsif @interest.valid?
      InterestMailer.expression(@interest).deliver_now
      redirect_to get_involved_path(sent: 1)
    else
      render :new, status: :unprocessable_entity
    end
  rescue StandardError => e
    Rails.logger.error("Expression of interest could not be sent: #{e.class}: #{e.message}")
    flash.now[:error] = "Your message could not be sent. Please try again later or write to #{Rails.application.settings[:contact_email]}."
    render :new, status: :service_unavailable
  end

  private

  def interest_params
    params.require(:interest_expression).permit(:name, :email, :github, :role, :notes, :consent, :website)
  end

  def require_form_enabled
    return if InterestExpression.enabled?

    contact = Rails.application.settings[:contact_email].presence
    render plain: (contact ? "Please write to #{contact}." : "Not available."), status: :not_found
  end
end
