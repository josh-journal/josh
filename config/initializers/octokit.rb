Octokit.auto_paginate = true
require Rails.root.join("lib/trial_github") if JoshTrial.simulated?
GITHUB = JoshTrial.simulated? ? TrialGithub.new : Octokit::Client.new(access_token: ENV['GH_TOKEN'])
