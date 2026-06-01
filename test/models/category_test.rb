require "test_helper"

class CategoryTest < ActiveSupport::TestCase
  test "is valid with a name" do
    category = Category.new(name: "Sports")
    assert category.valid?
  end

  test "requires unique name" do
    duplicate = Category.new(name: categories(:one).name)
    assert_not duplicate.valid?
  end

  test "can have products" do
    category = categories(:one)
    product = products(:tshirt)

    category.products << product

    assert_includes category.products.reload, product
  end
end
