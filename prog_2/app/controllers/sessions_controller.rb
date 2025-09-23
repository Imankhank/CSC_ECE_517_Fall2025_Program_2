class SessionsController < ApplicationController
  def new
  end

  def create
    student = Student.find_by(username: params[:username])

    if student&.authenticate(params[:password])
      session[:student_id] = student.id
      redirect_to student_path(student), notice: "Logged in successfully!"
    else
      flash.now[:alert] = "Invalid username or password"
      render :new
    end
  end

  def destroy
    session[:student_id] = nil
    redirect_to login_path, notice: "Logged out!"
  end

end
