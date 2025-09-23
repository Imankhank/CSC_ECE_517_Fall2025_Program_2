class Feedback < ApplicationRecord
    belongs_to :course
    belongs_to :student

    validates :rating, presence: true, inclusion: { in: 1..5 }
    validates :comment, presence: true
    validates :student_id, uniqueness: { scope: :course_id, message: "has already left feedback for this course" }
end
