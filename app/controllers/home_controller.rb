class HomeController < ApplicationController
  def index
    @recent_publications = ExternalPublication.published.ordered.limit(2)
  end
end
