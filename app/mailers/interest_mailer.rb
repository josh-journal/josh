class InterestMailer < ApplicationMailer
  def expression(interest)
    @interest = interest
    mail(
      to: Rails.application.settings[:contact_email],
      reply_to: interest.email,
      subject: "[JOSH] Expression of interest: #{interest.role_label} — #{interest.name}"
    )
  end
end
