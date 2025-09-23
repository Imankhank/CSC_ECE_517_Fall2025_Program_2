class CreateEnrollmentTransactions < ActiveRecord::Migration[8.0]
  def change
    create_table :enrollment_transactions do |t|
      t.integer :enrollment_number
      t.string :phone_number

      t.timestamps
    end
  end
end
