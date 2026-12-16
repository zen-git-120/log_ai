class RecordPurpose < ApplicationRecord
  belongs_to :record
  belongs_to :purpose
end
