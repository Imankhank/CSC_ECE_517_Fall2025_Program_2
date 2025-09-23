class EnrollmentTransaction < ApplicationRecord
    self.primary_key = 'enrollment_number'
    
    belongs_to :course
    belongs_to :student

    enum status: { waitlisted: 0, confirmed: 1, dropped: 2 }

    validates :enrollment_number, presence: true, uniqueness: true
    validates :course_id, :student_id, :status, presence: true
    validates :phone_number, presence: true
end
