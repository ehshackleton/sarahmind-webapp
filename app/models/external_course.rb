class ExternalCourse < ApplicationRecord
  validates :title, presence: true
  validates :provider, presence: true
  validates :description, presence: true
  validates :external_url, presence: true, format: { with: URI::DEFAULT_PARSER.make_regexp(%w[http https]) }

  scope :active, -> { where(is_active: true) }
  scope :ordered, -> { order(created_at: :desc) }
end
