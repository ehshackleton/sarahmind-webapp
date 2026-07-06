module Portal
  class HelpResourcesController < BaseController
    before_action :set_resource, only: %i[show edit update destroy]

    def index
      @resources = policy_scope(HelpResource).ordered
      authorize HelpResource
    end

    def show
      authorize @resource
    end

    def new
      @resource = HelpResource.new(is_active: true)
      authorize @resource
    end

    def create
      @resource = HelpResource.new(resource_params)
      authorize @resource

      if @resource.save
        log_audit!("help_resource.create", auditable: @resource)
        redirect_to portal_help_resource_path(@resource), notice: "Recurso creado."
      else
        render :new, status: :unprocessable_content
      end
    end

    def edit
      authorize @resource
    end

    def update
      authorize @resource

      if @resource.update(resource_params)
        log_audit!("help_resource.update", auditable: @resource)
        redirect_to portal_help_resource_path(@resource), notice: "Recurso actualizado."
      else
        render :edit, status: :unprocessable_content
      end
    end

    def destroy
      authorize @resource
      @resource.destroy
      log_audit!("help_resource.destroy", auditable: @resource)
      redirect_to portal_help_resources_path, notice: "Recurso eliminado."
    end

    private

    def set_resource
      @resource = policy_scope(HelpResource).find(params[:id])
    end

    def resource_params
      params.require(:help_resource).permit(
        :name, :provider, :category, :description, :external_url,
        :country_or_scope, :emergency_level, :verified_at, :is_active
      )
    end
  end
end
