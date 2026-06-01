require "test_helper"

class SubscriberTest < ActiveSupport::TestCase
  test "belongs to product" do
    assert_equal products(:tshirt), subscribers(:david).product
  end

  test "generates unsubscribe token" do
    token = subscribers(:david).generate_token_for(:unsubscribe)
    assert_not_nil token
  end
end
