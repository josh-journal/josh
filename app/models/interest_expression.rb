# A non-binding expression of interest from a prospective author, reviewer or
# editor. It is not stored: it is validated and sent by email to the contact
# address.
class InterestExpression
  include ActiveModel::Model
  include ActiveModel::Attributes

  ROLES = {
    "author" => "Author",
    "reviewer" => "Reviewer",
    "editor" => "Editor",
    "several" => "More than one role / not sure yet"
  }.freeze

  attribute :name, :string
  attribute :email, :string
  attribute :github, :string
  attribute :role, :string
  attribute :notes, :string
  attribute :consent, :boolean
  # Honeypot: hidden from people, often filled in by bots.
  attribute :website, :string

  validates :name, presence: true, length: { maximum: 120 }
  validates :email, presence: true, length: { maximum: 254 },
                    format: { with: URI::MailTo::EMAIL_REGEXP, message: "is not a valid email address" }
  validates :github, length: { maximum: 39 },
                     format: { with: /\A[a-z\d](?:[a-z\d-]{0,37}[a-z\d])?\z/i, message: "is not a valid GitHub username" },
                     allow_blank: true
  validates :role, inclusion: { in: ROLES.keys, message: "must be selected" }
  validates :notes, length: { maximum: 2000 }
  validates :consent, acceptance: { accept: true, message: "is required to send the form" }

  def self.enabled?
    Rails.application.settings[:contact_email].present? &&
      Rails.application.settings[:noreply_email].present? &&
      ActionMailer::Base.perform_deliveries
  end

  def github=(value)
    super(value.to_s.strip.delete_prefix("@").presence)
  end

  %i[name email notes].each do |field|
    define_method(:"#{field}=") { |value| super(value.to_s.strip) }
  end

  def spam?
    website.present?
  end

  def role_label
    ROLES.fetch(role, role)
  end
end
