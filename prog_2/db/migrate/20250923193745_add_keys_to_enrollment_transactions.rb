class AddKeysToEnrollmentTransactions < ActiveRecord::Migration[8.0]
  def change
    add_reference :enrollment_transactions, :course, null: false, foreign_key: true
    add_reference :enrollment_transactions, :student, null: false, foreign_key: true
  end
end
