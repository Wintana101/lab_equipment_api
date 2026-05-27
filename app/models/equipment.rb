class Equipment < ApplicationRecord
  belongs_to :category
  has_many :maintenance_records, dependent: :destroy

  validates :name, presence: true
  validates :serial_number,
            presence: true,
            uniqueness: true,
            format: {
              with: /\A[A-Z]{3}-\d{3}\z/,
              message: "must match format XXX-NNN"
            }

 validates :status,
          presence: true,
          inclusion: {
            in: %w[available in_use maintenance]
          }

  validate :valid_equipment_name

  private

  def valid_equipment_name
    if name.blank?
      errors.add(:name, "can't be blank")
      return
    end

    if name.length < 3
      errors.add(:name, "must be at least 3 characters")
    end

    unless name.match?(/[A-Za-z]/)
      errors.add(:name, "must contain at least one letter")
    end
  end
end
