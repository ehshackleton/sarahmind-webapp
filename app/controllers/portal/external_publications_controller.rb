module Portal
  class ExternalPublicationsController < BaseController
    before_action :set_publication, only: %i[show edit update destroy]

    def index
      @publications = policy_scope(ExternalPublication).ordered
      authorize ExternalPublication
    end

    def show
      authorize @publication
    end

    def new
      @publication = ExternalPublication.new(status: :draft)
      authorize @publication
    end

    def create
      @publication = ExternalPublication.new(publication_params)
      authorize @publication

      if @publication.save
        log_audit!("external_publication.create", auditable: @publication)
        redirect_to portal_external_publication_path(@publication), notice: "Noticia creada."
      else
        render :new, status: :unprocessable_content
      end
    end

    def edit
      authorize @publication
    end

    def update
      authorize @publication

      if @publication.update(publication_params)
        log_audit!("external_publication.update", auditable: @publication)
        redirect_to portal_external_publication_path(@publication), notice: "Noticia actualizada."
      else
        render :edit, status: :unprocessable_content
      end
    end

    def destroy
      authorize @publication
      @publication.destroy
      log_audit!("external_publication.destroy", auditable: @publication)
      redirect_to portal_external_publications_path, notice: "Noticia eliminada."
    end

    private

    def set_publication
      @publication = policy_scope(ExternalPublication).find(params[:id])
    end

    def publication_params
      params.require(:external_publication).permit(
        :title, :source_name, :source_url, :publication_date, :summary,
        :category, :status, :published_at, :reviewed_at
      )
    end
  end
end
