require "test_helper"

class CategoriesControllerTest < ActionDispatch::IntegrationTest
  setup { @user = users(:one) }

  test "index works without login" do
    get categories_url
    assert_response :success
  end

  test "create needs login" do
    post categories_url, params: { category: { name: "Sports" } }
    assert_redirected_to new_session_path
  end

  test "create when logged in" do
    sign_in_as @user

    assert_difference("Category.count", 1) do
      post categories_url, params: { category: { name: "Sports" } }
    end

    assert_redirected_to categories_url
  end

  test "destroy when logged in" do
    sign_in_as @user
    category = categories(:two)

    assert_difference("Category.count", -1) do
      delete category_url(category)
    end

    assert_redirected_to categories_url
  end
end
