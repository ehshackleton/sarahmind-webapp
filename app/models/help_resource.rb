class HelpResource < ApplicationRecord
  CATEGORIES = %w[institucional juridica apoyo_comunitario salud denuncia].freeze
  EMERGENCY_LEVELS = %w[informativo orientacion denuncia emergencia].freeze

  validates :name, presence: true
  validates :category, presence: true, inclusion: { in: CATEGORIES }
  validates :description, presence: true, length: { maximum: 320 }
  validates :external_url, presence: true, format: { with: URI::DEFAULT_PARSER.make_regexp(%w[http https]) }
  validates :emergency_level, inclusion: { in: EMERGENCY_LEVELS }

  scope :active, -> { where(is_active: true) }
  scope :ordered, -> { order(:category, :name) }
end
