module EditorialPublishable
  extend ActiveSupport::Concern

  included do
    enum :status, {
      draft: "draft",
      clinical_review: "clinical_review",
      approved: "approved",
      published: "published"
    }, prefix: true

    scope :published, lambda {
      where(status: "published").where("published_at IS NULL OR published_at <= ?", Time.current)
    }

    before_validation :set_published_at, if: :status_published?
  end

  private

  def set_published_at
    self.published_at = Time.current if published_at.blank? || published_at.future?
  end
end
