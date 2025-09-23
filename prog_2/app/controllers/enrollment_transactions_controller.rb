class EnrollmentTransactionsController < ApplicationController
  before_action :set_enrollment_transaction, only: %i[ show edit update destroy ]

  # GET /enrollment_transactions or /enrollment_transactions.json
  def index
    @enrollment_transactions = EnrollmentTransaction.all
  end

  # GET /enrollment_transactions/1 or /enrollment_transactions/1.json
  def show
  end

  # GET /enrollment_transactions/new
  def new
    @enrollment_transaction = EnrollmentTransaction.new
  end

  # GET /enrollment_transactions/1/edit
  def edit
  end

  # POST /enrollment_transactions or /enrollment_transactions.json
  def create
    @enrollment_transaction = EnrollmentTransaction.new(
      student_id: session[:student_id],
      course_id: params[:id],
      
    )

    @enrollment_transaction.course_id = 
    @enrollment_transaction.student_id = 
    @enrollment_transaction.enrollment_number = 
    @enrollment_transaction.phone_number = 

    respond_to do |format|
      if @enrollment_transaction.save
        format.html { redirect_to @enrollment_transaction, notice: "Enrollment transaction was successfully created." }
        format.json { render :show, status: :created, location: @enrollment_transaction }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @enrollment_transaction.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /enrollment_transactions/1 or /enrollment_transactions/1.json
  def update
    respond_to do |format|
      if @enrollment_transaction.update(enrollment_transaction_params)
        format.html { redirect_to @enrollment_transaction, notice: "Enrollment transaction was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @enrollment_transaction }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @enrollment_transaction.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /enrollment_transactions/1 or /enrollment_transactions/1.json
  def destroy
    @enrollment_transaction.destroy!

    respond_to do |format|
      format.html { redirect_to enrollment_transactions_path, notice: "Enrollment transaction was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_enrollment_transaction
      @enrollment_transaction = EnrollmentTransaction.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def enrollment_transaction_params
      params.expect(enrollment_transaction: [ :enrollment_number, :phone_number ])
    end
end
