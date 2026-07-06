class ContactMailer < ApplicationMailer
  def new_message(contact_message)
    @contact_message = contact_message
    mail(
      to: ENV.fetch("CONTACT_INBOX_EMAIL", "eqmunozh@gmail.com"),
      reply_to: contact_message.email,
      subject: "Nuevo mensaje de contacto — SarahMind"
    )
  end
end
