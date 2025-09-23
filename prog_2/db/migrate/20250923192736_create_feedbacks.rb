class CreateFeedbacks < ActiveRecord::Migration[8.0]
  def change
    create_table :feedbacks do |t|
      t.integer :rating
      t.string :comment

      t.timestamps
    end
  end
end
