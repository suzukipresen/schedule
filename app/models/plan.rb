class Plan < ApplicationRecord
  validates :title, presence:true, length: {maximum:20}
  validates :start_date, presence:true
  validates :end_date, presence: true
  validates :plan_memo, length: {maximum:500}

  validate :start_end_check

  private
  def start_end_check
    return if start_date.blank? || end_date.blank?

    if end_date < start_date
      errors.add(:end_date,"は開始日以降の日付で選択してください")
    end
  end

end
