class TrialGithub
  Issue = Struct.new(:number, :title, :body, :labels, :created_at, :closed_at, :html_url, keyword_init: true)
  Label = Struct.new(:name)
  Comment = Struct.new(:body, :created_at, keyword_init: true)

  def create_issue(_repository, title, body, options = {})
    issue = TrialIssue.create!(
      title: title,
      body: body,
      labels: options.fetch(:labels, "").split(",").map(&:strip).reject(&:empty?),
      assignees: options.fetch(:assignees, [])
    )
    issue_result(issue)
  end

  def list_issues(_repository, options = {})
    labels = options[:labels].to_s.split(",").map(&:strip).reject(&:empty?)
    TrialIssue.where(state: options.fetch(:state, "open")).order(:id).filter_map do |issue|
      issue_result(issue) if (labels - issue.labels).empty?
    end
  end
  alias issues list_issues

  def issue_comments(_repository, number)
    TrialIssue.find(number).comments.map do |comment|
      Comment.new(body: comment.fetch("body"), created_at: Time.iso8601(comment.fetch("created_at")))
    end
  end

  def add_comment(_repository, number, body)
    issue = TrialIssue.find(number)
    issue.update!(comments: issue.comments + [{ body: body, created_at: Time.current.iso8601 }])
    issue_comments(nil, number).last
  end

  def team_members(_team_id)
    Editor.active.map { |editor| Struct.new(:login).new(editor.login) }
  end

  private

  def issue_result(issue)
    Issue.new(
      number: issue.id, title: issue.title, body: issue.body,
      labels: issue.labels.map { |label| Label.new(label) },
      created_at: issue.created_at, closed_at: issue.closed_at,
      html_url: "/trial/issues/#{issue.id}"
    )
  end
end
