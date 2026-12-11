module ApplicationHelper
  include SettingsHelper
  include Pagy::Frontend

  def documentation_url
    Rails.application.settings[:docs_url].presence ||
      "https://github.com/#{Rails.application.settings['github']}/tree/main/docs"
  end

  INTEREST_ROLES = {
    "author" => {
      title: "Authors",
      text: "You develop open hardware used in research and would consider taking part in a non-binding pilot.",
      fields: ["Name", "Affiliation and country", "Research field", "Project repository (optional)",
               "Short description of the hardware", "Would you consider a non-binding pilot? (yes/no/maybe)"]
    },
    "reviewer" => {
      title: "Reviewers",
      text: "You can assess open hardware designs, documentation, test evidence or their research use.",
      fields: ["Name", "Affiliation and country", "ORCID (optional)", "Research disciplines",
               "Technical competencies (e.g. electronics, mechanical, instrumentation, firmware)",
               "Approximate availability"]
    },
    "editor" => {
      title: "Editors",
      text: "You would like to help found the editorial team, shape the review process and handle submissions.",
      fields: ["Name", "Affiliation and country", "ORCID (optional)", "Research disciplines and technical competencies",
               "Editorial or reviewing experience", "Approximate availability (submissions per year)"]
    }
  }.freeze

  def contact_email
    Rails.application.settings[:contact_email].presence
  end

  # Only HTTPS form links are rendered.
  def interest_form_url
    url = Rails.application.settings[:interest_form_url].to_s
    url if url.start_with?("https://")
  end

  def interest_mail_to(role, label, **options)
    details = INTEREST_ROLES.fetch(role)
    body = "Expression of interest (non-binding)\n\n" + details[:fields].map { |f| "#{f}: " }.join("\n")
    mail_to contact_email, label, subject: "JOSH: interest as #{role}", body: body, **options
  end

  # Paper title with any supported LaTeX (e.g. "H$_3^+$") rendered as HTML
  def title_html(title)
    TitleFormatter.html(title)
  end

  # Paper title as Unicode plain text (e.g. "H₃⁺"), for <title>, meta tags and feeds.
  # Also used for citation strings, which embed the title and are copied as text.
  def title_text(title)
    TitleFormatter.plain(title)
  end

  def flash_class_for(flash_level)
    case flash_level
    when 'error'
      'alert-danger'
    when 'warning'
      'alert-warning'
    when 'notice'
      'alert-primary'
    else
      'alert-primary'
    end
  end

  def nav_link(link_text, link_path)
    class_name = current_page?(link_path) ? 'active' : ''

    content_tag(:li, class: class_name) do
      link_to link_text, link_path
    end
  end

  # Decide whether to show the 'update your profile' link
  def show_profile_banner?
    return false unless current_user
    return false if controller.action_name == "profile"

    if current_user.profile_complete?
      return false
    else
      return true
    end
  end

  def link_to_query(body, url, query)
    link_to(body, [url, query.to_param].join("?")).html_safe
  end

  def name_and_tagline
    "#{setting(:name)} (#{setting(:abbreviation)}) is #{setting(:tagline)}".html_safe
  end

  def avatar(username)
    return "https://github.com/#{username.sub(/^@/, "")}.png"
  end

  def paper_track_label(github_issue)
    id = github_issue.number
    paper = Paper.where('review_issue_id = ?', id).first
    return "" unless paper && paper.track
    content_tag(:span, paper.track.label, style: "padding: 3px; margin-right: 3px; border-radius: 2px; background-color: ##{paper.track.label_color}; color: #000000;")
  end

  def scope_link_for_issue(github_issue)
    id = github_issue.number
    paper = Paper.where('review_issue_id = ? OR meta_review_issue_id = ?', id, id).first
    
    return "" unless paper
    return url_for(paper)
  end

  def social_media_links
    links = []
    links << link_to("Twitter", "https://twitter.com/#{setting(:twitter)}", target: "_blank", title: "#{setting(:twitter)}").html_safe if setting(:twitter).present?
    links << link_to("Bluesky", "https://bsky.app/profile/#{setting(:bluesky)}", target: "_blank", title: "#{setting(:bluesky)}").html_safe if setting(:bluesky).present?
    links << link_to("Mastodon", setting(:mastodon_url), target: "_blank", rel: "me", title: "#{setting(:mastodon_url)}").html_safe if setting(:mastodon_url).present?
    links
  end

  # Decide whether to show the scope update banner
  def show_scope_update_banner?
    # Don't show if user has dismissed it (cookie check)
    cookies[:scope_banner_dismissed] != "true"
  end
end
