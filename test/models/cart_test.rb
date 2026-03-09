require "test_helper"

class CartTest < ActiveSupport::TestCase
  fixtures :products, :carts

  test "adding product to cart" do
    cart = carts(:empty)
    cart.add_product(products(:pragprog)).save!

    assert cart.line_items.length == 1
  end

  test "adding two of the same product to cart" do
    cart = carts(:empty)
    2.times { cart.add_product(products(:pragprog)).save! }

    assert cart.line_items.length == 1
    assert cart.line_items.first.quantity == 2
  end

  test "adding two different products to cart" do
    cart = carts(:empty)
    cart.add_product(products(:pragprog)).save
    cart.add_product(products(:one)).save

    assert cart.line_items.length == 2
    cart.line_items.each do |line_item|
      assert line_item.quantity == 1
    end
  end
end
