module Portal
  class ExternalCoursesController < BaseController
    before_action :set_course, only: %i[show edit update destroy]

    def index
      @courses = policy_scope(ExternalCourse).ordered
      authorize ExternalCourse
    end

    def show
      authorize @course
    end

    def new
      @course = ExternalCourse.new(is_active: true)
      authorize @course
    end

    def create
      @course = ExternalCourse.new(course_params)
      authorize @course

      if @course.save
        log_audit!("external_course.create", auditable: @course)
        redirect_to portal_external_course_path(@course), notice: "Curso creado."
      else
        render :new, status: :unprocessable_content
      end
    end

    def edit
      authorize @course
    end

    def update
      authorize @course

      if @course.update(course_params)
        log_audit!("external_course.update", auditable: @course)
        redirect_to portal_external_course_path(@course), notice: "Curso actualizado."
      else
        render :edit, status: :unprocessable_content
      end
    end

    def destroy
      authorize @course
      @course.destroy
      log_audit!("external_course.destroy", auditable: @course)
      redirect_to portal_external_courses_path, notice: "Curso eliminado."
    end

    private

    def set_course
      @course = policy_scope(ExternalCourse).find(params[:id])
    end

    def course_params
      params.require(:external_course).permit(
        :title, :provider, :description, :cost_label, :external_url,
        :format, :audience, :disclaimer, :is_active, :reviewed_at
      )
    end
  end
end
