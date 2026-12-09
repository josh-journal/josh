class CreateTrialIssues < ActiveRecord::Migration[7.2]
  def change
    create_table :trial_issues do |t|
      t.string :title, null: false
      t.text :body, null: false
      t.jsonb :labels, null: false, default: []
      t.jsonb :assignees, null: false, default: []
      t.jsonb :comments, null: false, default: []
      t.string :state, null: false, default: "open"
      t.datetime :closed_at
      t.timestamps
    end
  end
end
