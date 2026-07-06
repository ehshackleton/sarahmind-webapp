module Portal
  class EditorialPagesController < BaseController
    before_action :set_page, only: %i[show edit update destroy]

    def index
      @pages = policy_scope(EditorialPage).order(:slug)
      authorize EditorialPage
    end

    def show
      authorize @page
    end

    def new
      @page = EditorialPage.new(status: :draft, sections: [])
      authorize @page
    end

    def create
      @page = EditorialPage.new
      assign_page_attributes(@page)
      authorize @page

      if @page.errors.empty? && @page.save
        log_audit!("editorial_page.create", auditable: @page)
        redirect_to portal_editorial_page_path(@page), notice: "Página creada."
      else
        render :new, status: :unprocessable_content
      end
    end

    def edit
      authorize @page
    end

    def update
      authorize @page
      assign_page_attributes(@page)

      if @page.errors.empty? && @page.save
        log_audit!("editorial_page.update", auditable: @page)
        redirect_to portal_editorial_page_path(@page), notice: "Página actualizada."
      else
        render :edit, status: :unprocessable_content
      end
    end

    def destroy
      authorize @page
      slug = @page.slug
      @page.destroy
      log_audit!("editorial_page.destroy", metadata: { slug: slug })
      redirect_to portal_editorial_pages_path, notice: "Página eliminada."
    end

    private

    def set_page
      @page = policy_scope(EditorialPage).find(params[:id])
    end

    def assign_page_attributes(page)
      page.assign_attributes(page_params)
      parse_sections_json(page)
    end

    def parse_sections_json(page)
      json = params.dig(:editorial_page, :sections_json)
      return if json.blank?

      page.sections = JSON.parse(json)
    rescue JSON::ParserError
      page.errors.add(:sections, "JSON inválido")
    end

    def page_params
      params.require(:editorial_page).permit(
        :slug, :title, :lead, :seo_title, :seo_description, :emergency_banner,
        :status, :published_at, :reviewed_at
      )
    end
  end
end
