class ExternalPublication < ApplicationRecord
  include EditorialPublishable

  belongs_to :reviewer, class_name: "User", optional: true

  validates :title, presence: true
  validates :source_name, presence: true
  validates :source_url, presence: true, format: { with: URI::DEFAULT_PARSER.make_regexp(%w[http https]) }
  validates :summary, presence: true, length: { maximum: 280 }
  validates :status, inclusion: { in: statuses.keys }

  scope :ordered, -> { order(publication_date: :desc, created_at: :desc) }
end
