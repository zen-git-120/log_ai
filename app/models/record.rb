class Record < ApplicationRecord
  belongs_to :user

  has_many :record_ais, dependent: :destroy
  has_many :record_purposes, dependent: :destroy
  has_many :ais, through: :record_ais
  has_many :purposes, through: :record_purposes

  scope :recent_first, -> { order(used_on: :desc, created_at: :desc, id: :desc) }

  before_validation :strip_body

  validates :body, :used_on, :ais, :purposes, presence: true
  validate :used_on_within_account_period

  def self.count_by_used_on(period)
    where(used_on: period).group(:used_on).count
  end

  private

  def strip_body
    self.body = body&.strip
  end

  def used_on_within_account_period
    return if used_on.nil?

    today = Time.zone.today
    errors.add(:used_on, :in_future) if used_on > today

    return if user.nil?

    account_created_on = user.created_at&.in_time_zone&.to_date || today
    errors.add(:used_on, :before_account_creation) if used_on < account_created_on
  end
end
