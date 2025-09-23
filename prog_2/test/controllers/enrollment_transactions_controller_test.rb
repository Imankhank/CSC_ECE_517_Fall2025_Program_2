require "test_helper"

class EnrollmentTransactionsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @enrollment_transaction = enrollment_transactions(:one)
  end

  test "should get index" do
    get enrollment_transactions_url
    assert_response :success
  end

  test "should get new" do
    get new_enrollment_transaction_url
    assert_response :success
  end

  test "should create enrollment_transaction" do
    assert_difference("EnrollmentTransaction.count") do
      post enrollment_transactions_url, params: { enrollment_transaction: { enrollment_number: @enrollment_transaction.enrollment_number, phone_number: @enrollment_transaction.phone_number } }
    end

    assert_redirected_to enrollment_transaction_url(EnrollmentTransaction.last)
  end

  test "should show enrollment_transaction" do
    get enrollment_transaction_url(@enrollment_transaction)
    assert_response :success
  end

  test "should get edit" do
    get edit_enrollment_transaction_url(@enrollment_transaction)
    assert_response :success
  end

  test "should update enrollment_transaction" do
    patch enrollment_transaction_url(@enrollment_transaction), params: { enrollment_transaction: { enrollment_number: @enrollment_transaction.enrollment_number, phone_number: @enrollment_transaction.phone_number } }
    assert_redirected_to enrollment_transaction_url(@enrollment_transaction)
  end

  test "should destroy enrollment_transaction" do
    assert_difference("EnrollmentTransaction.count", -1) do
      delete enrollment_transaction_url(@enrollment_transaction)
    end

    assert_redirected_to enrollment_transactions_url
  end
end
