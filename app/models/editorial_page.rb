class EditorialPage < ApplicationRecord
  include EditorialPublishable

  belongs_to :reviewer, class_name: "User", optional: true

  before_validation :normalize_slug

  validates :slug, presence: true, uniqueness: true
  validates :title, presence: true
  validates :status, inclusion: { in: statuses.keys }

  def self.find_published!(slug)
    published.find_by!(slug: slug)
  end

  private

  def normalize_slug
    base = slug.presence || title
    self.slug = base.to_s.parameterize
  end
end
