class TrialIssuesController < ApplicationController
  before_action :require_user

  def show
    return head :not_found unless JoshTrial.simulated?

    @issue = TrialIssue.find(params[:id])
  end
end
