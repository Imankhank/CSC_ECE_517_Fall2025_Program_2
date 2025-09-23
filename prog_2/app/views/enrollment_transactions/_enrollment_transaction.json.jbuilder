json.extract! enrollment_transaction, :id, :enrollment_number, :phone_number, :created_at, :updated_at
json.url enrollment_transaction_url(enrollment_transaction, format: :json)
