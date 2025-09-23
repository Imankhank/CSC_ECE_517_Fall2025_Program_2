require "application_system_test_case"

class EnrollmentTransactionsTest < ApplicationSystemTestCase
  setup do
    @enrollment_transaction = enrollment_transactions(:one)
  end

  test "visiting the index" do
    visit enrollment_transactions_url
    assert_selector "h1", text: "Enrollment transactions"
  end

  test "should create enrollment transaction" do
    visit enrollment_transactions_url
    click_on "New enrollment transaction"

    fill_in "Enrollment number", with: @enrollment_transaction.enrollment_number
    fill_in "Phone number", with: @enrollment_transaction.phone_number
    click_on "Create Enrollment transaction"

    assert_text "Enrollment transaction was successfully created"
    click_on "Back"
  end

  test "should update Enrollment transaction" do
    visit enrollment_transaction_url(@enrollment_transaction)
    click_on "Edit this enrollment transaction", match: :first

    fill_in "Enrollment number", with: @enrollment_transaction.enrollment_number
    fill_in "Phone number", with: @enrollment_transaction.phone_number
    click_on "Update Enrollment transaction"

    assert_text "Enrollment transaction was successfully updated"
    click_on "Back"
  end

  test "should destroy Enrollment transaction" do
    visit enrollment_transaction_url(@enrollment_transaction)
    click_on "Destroy this enrollment transaction", match: :first

    assert_text "Enrollment transaction was successfully destroyed"
  end
end
