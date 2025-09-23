class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern
  helper_method :current_student, :student_logged_in?


  def current_student
    @current_student ||= Student.find_by(id: session[:student_id]) if session[:student_id]
  end

  def student_logged_in?
    current_student.present?
  end

  def require_student_login
    unless student_logged_in?
      redirect_to login_path, alert: "Please log in first"
    end
  end
end
