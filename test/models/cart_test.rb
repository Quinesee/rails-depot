require "test_helper"

class CartTest < ActiveSupport::TestCase
  fixtures :products, :carts

  test "adding product to cart" do
    cart = carts(:empty)
    cart.add_product(products(:pragprog)).save!

    assert_equal 1, cart.line_items.length
  end

  test "adding two of the same product to cart" do
    cart = carts(:empty)
    2.times { cart.add_product(products(:pragprog)).save! }

    assert_equal 1, cart.line_items.length
    assert_equal 2, cart.line_items.first.quantity
  end

  test "adding two different products to cart" do
    cart = carts(:empty)
    cart.add_product(products(:pragprog)).save
    cart.add_product(products(:one)).save

    assert_equal 2, cart.line_items.length
    cart.line_items.each do |line_item|
      assert_equal 1, line_item.quantity
    end
  end
end
