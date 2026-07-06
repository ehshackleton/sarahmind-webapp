class PublicController < ApplicationController
  def about
    @page = EditorialPage.published.find_by(slug: "quienes-somos")
  end

  def treatments
    @page = EditorialPage.published.find_by(slug: "tratamientos-acompanamiento")
  end

  def interventions
    @page = EditorialPage.published.find_by(slug: "intervenciones-especificas")
  end

  def courses
    @courses = ExternalCourse.active.ordered
  end

  def news
    @publications = ExternalPublication.published.ordered
  end

  def help_resources
    @resources = HelpResource.active.ordered
  end

  def contact
    @contact_message = ContactMessage.new
  end

  def privacy
    @page = EditorialPage.published.find_by(slug: "privacidad")
  end

  def terms
    @page = EditorialPage.published.find_by(slug: "terminos")
  end
end
