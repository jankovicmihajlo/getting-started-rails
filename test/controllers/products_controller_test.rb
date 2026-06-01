require "test_helper"

class ProductsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @product = products(:tshirt)
    @user = users(:one)
  end

  test "index is public" do
    get products_url
    assert_response :success
    assert_match @product.name, response.body
  end

  test "index filters by search query" do
    get products_url, params: { q: "Shirt" }
    assert_response :success
    assert_match @product.name, response.body
  end

  test "show is public" do
    get product_url(@product)
    assert_response :success
  end

  test "new requires authentication" do
    get new_product_url
    assert_redirected_to new_session_path

    sign_in_as @user
    get new_product_url
    assert_response :success
  end

  test "create product when signed in" do
    sign_in_as @user
    assert_difference("Product.count") do
      post products_url, params: {
        product: { name: "Hat", price: 12.99, inventory_count: 5 }
      }
    end
    assert_redirected_to product_url(Product.last)
  end

  test "update product when signed in" do
    sign_in_as @user
    patch product_url(@product), params: {
      product: { name: "Updated T-Shirt", price: 24.99, inventory_count: 10 }
    }
    assert_redirected_to product_url(@product)
    assert_equal "Updated T-Shirt", @product.reload.name
  end

  test "destroy product when signed in" do
    sign_in_as @user
    assert_difference("Product.count", -1) do
      delete product_url(@product)
    end
    assert_redirected_to products_url
  end
end
