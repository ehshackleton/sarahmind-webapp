class ContactMessagesController < ApplicationController
  def create
    if honeypot_triggered?
      redirect_to contact_path, notice: contact_success_message
      return
    end

    @contact_message = ContactMessage.new(contact_message_params)
    @contact_message.privacy_consent = ActiveModel::Type::Boolean.new.cast(params.dig(:contact_message, :privacy_consent))

    if @contact_message.save
      ContactMailer.new_message(@contact_message).deliver_later
      redirect_to contact_path, notice: contact_success_message
    else
      render "public/contact", status: :unprocessable_content
    end
  end

  private

  def contact_message_params
    params.require(:contact_message).permit(:name, :email, :phone, :reason, :body, :privacy_consent)
  end

  def honeypot_triggered?
    params.dig(:contact_message, :website).present?
  end

  def contact_success_message
    "Recibimos tu mensaje. Te responderemos por el canal indicado. Si existe riesgo inmediato, utiliza los servicios de emergencia o canales oficiales de ayuda."
  end
end
