class StoreController < ApplicationController
  include CurrentCart
  before_action :set_cart

  def index
    @products = Product.order(:title)
    update_page_counter
  end

  private
    def update_page_counter
      if session[:counter].nil?
      @counter = 0
      session[:counter] = @counter
      else
      session[:counter] += 1
      @counter = session[:counter]
      end
    end
end
