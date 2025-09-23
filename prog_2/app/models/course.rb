class Course < ApplicationRecord
    has_many :enrollments, dependent: :destroy
    has_many :students, through: :enrollments
    has_many :feedbacks, dependent: :destroy

    validates :title, :instructor_name, :description, :schedule,
                :capacity, :waitlist_capacity, presence: true
    validates :capacity, :waitlist_capacity, numericality: { greater_than_or_equal_to: 0 }
end

