require "rails_helper"
require "rake"

RSpec.describe "Trial task safety" do
  before(:all) do
    Rails.application.load_tasks
  end

  before do
    allow(JoshTrial).to receive(:enabled?).and_return(true)
  end

  {
    "editorials:send_weekly_emails" => "Editorial email tasks are disabled in trial mode",
    "editorials:send_query_scope_email" => "Editorial email tasks are disabled in trial mode",
    "sync:cleanup_paper_branches" => "Branch cleanup is disabled in trial mode",
    "portico:deposit" => "Portico deposits are disabled in trial mode"
  }.each do |task_name, message|
    it "blocks #{task_name} before any external work" do
      task = Rake::Task[task_name]
      task.reenable
      expect { task.invoke }.to raise_error(RuntimeError, message)
    end
  end
end
