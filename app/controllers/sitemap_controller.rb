class SitemapController < ApplicationController
  def show
    @static_paths = [
      root_path,
      about_path,
      treatments_path,
      interventions_path,
      courses_path,
      news_path,
      help_resources_path,
      contact_path,
      privacy_path,
      terms_path
    ]
  end
end
