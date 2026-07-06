class ContactMessage < ApplicationRecord
  REASONS = {
    "orientacion" => "Orientación",
    "tratamientos" => "Tratamientos",
    "cursos" => "Cursos",
    "otro" => "Otro"
  }.freeze

  enum :status, {
    pending: "pending",
    responded: "responded"
  }, prefix: true

  validates :email, presence: true, format: { with: URI::MailTo::EMAIL_REGEXP }
  validates :reason, presence: true, inclusion: { in: REASONS.keys }
  validates :body, presence: true, length: { maximum: 1000 }
  validates :name, length: { maximum: 100 }, allow_blank: true
  validates :privacy_consent, acceptance: { message: "debes aceptar la política de privacidad" }

  scope :recent, -> { order(created_at: :desc) }
end
