require "test_helper"

class ProductsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @product = products(:one)
    @title = "The Great Book #{rand(1000)}"
  end

  test "should get index" do
    get products_url
    assert_response :success
    assert_select "h1", "Products"
    assert_select "#products a", "New product"
  end

  test "should get new" do
    get new_product_url
    assert_response :success
    assert_select "form" do
      assert_select "input", 4
      assert_select "textarea", 1
    end
  end

  test "should create product" do
    assert_difference("Product.count") do
      post products_url, params: { product: { description: @product.description, price: @product.price, title: @title, image: file_fixture_upload("lorem.jpg", "image/jpeg") } }
    end

    assert_redirected_to product_url(Product.last)
  end

  test "should show product" do
    get product_url(@product)
    assert_response :success
  end

  test "should get edit" do
    get edit_product_url(@product)
    assert_response :success
  end

  test "should update product" do
    patch product_url(@product), params: { product: { description: @product.description, price: @product.price, title: @title } }
    assert_redirected_to product_url(@product)
  end

  test "should destroy product" do
    assert_raises ActiveRecord::RecordNotDestroyed do
      delete product_url(products(:two))
    end

    assert Product.exists?(products(:two).id)
  end

  test "should have three products with formatted prices" do
    get products_url
    assert_select "#products tbody tr", 3
    assert_select "p", /\$[,\d]+\.\d\d/
  end
end
