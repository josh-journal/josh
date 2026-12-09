class TrialSessionsController < ApplicationController
  def create
    return head :not_found unless JoshTrial.simulated?

    role = params[:role]
    return head :bad_request unless %w[author editor].include?(role)

    user = User.find_or_create_by!(provider: "josh-trial", uid: role) do |record|
      record.name = "Test #{role.capitalize}"
      record.email = "#{role}@example.invalid"
      record.github_username = "trial-#{role}"
    end
    if role == "editor"
      user.create_editor!(kind: "board", first_name: "Test", last_name: "Editor",
                          email: user.email, login: "trial-editor") unless user.editor
    end

    reset_session
    session[:user_id] = user.id
    redirect_to root_path, notice: "Signed in as a simulated #{role}."
  end
end
