class Ai < ApplicationRecord
  validates :name, presence: true
  validates :name, length: { in: 1..50 }, uniqueness: true, allow_blank: true
end
