class AddStatusToEnrollments < ActiveRecord::Migration[8.0]
  def change
    add_column :enrollment_transactions, :status, :integer
  end
end
