class AddKeysToFeedback < ActiveRecord::Migration[8.0]
  def change
    add_reference :feedbacks, :course, null: false, foreign_key: true
    add_reference :feedbacks, :student, null: false, foreign_key: true
  end
end
