require "test_helper"

class ProductTest < ActiveSupport::TestCase
  include ActionMailer::TestHelper

  test "sends email notifications when back in stock" do
    product = products(:tshirt)

    assert_equal 2, product.subscribers.count

    product.update!(inventory_count: 0)

    assert_enqueued_emails 2 do
      product.update!(inventory_count: 99)
    end
  end
end
