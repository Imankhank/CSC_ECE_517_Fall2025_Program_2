class MakeEnrollmentNumberPrimaryKey < ActiveRecord::Migration[8.0]
  def change

    execute "DROP TABLE enrollment_transactions;"
    create_table :enrollment_transactions, id: false do |t|
      t.primary_key :enrollment_number
      t.string :phone_number
      t.integer :status

      t.timestamps
    end
    
    add_reference :enrollment_transactions, :course, null: false, foreign_key: true
    add_reference :enrollment_transactions, :student, null: false, foreign_key: true
  end
end
