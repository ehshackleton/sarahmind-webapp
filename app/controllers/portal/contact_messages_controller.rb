module Portal
  class ContactMessagesController < BaseController
    before_action :set_message, only: %i[show update]

    def index
      @messages = policy_scope(ContactMessage).recent
      authorize ContactMessage
    end

    def show
      authorize @message
    end

    def update
      authorize @message

      if @message.update(message_params)
        log_audit!("contact_message.update", auditable: @message)
        redirect_to portal_contact_message_path(@message), notice: "Mensaje actualizado."
      else
        render :show, status: :unprocessable_content
      end
    end

    private

    def set_message
      @message = policy_scope(ContactMessage).find(params[:id])
    end

    def message_params
      params.require(:contact_message).permit(:status)
    end
  end
end
