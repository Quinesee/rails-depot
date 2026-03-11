class LineItemsController < ApplicationController
  include CurrentCart
  before_action :set_cart, only: %i[ create decrease_quantity ]
  before_action :set_line_item, only: %i[ show edit update destroy decrease_quantity ]

  # GET /line_items or /line_items.json
  def index
    @line_items = LineItem.all
  end

  # GET /line_items/1 or /line_items/1.json
  def show
  end

  # GET /line_items/new
  def new
    @line_item = LineItem.new
  end

  # GET /line_items/1/edit
  def edit
  end

  # POST /line_items or /line_items.json
  def create
    product = Product.find(params[:product_id])
    @line_item = @cart.add_product(product)

    respond_to do |format|
      if @line_item.save
        format.turbo_stream { @current_item = @line_item }
        format.html { redirect_to store_index_url, notice: "#{product.title} added to the cart" }
        format.json { render :show, status: :created, location: @line_item }
        session[:counter] = 0
      else
        format.html { render :new, status: :unprocessable_entity, notice: "There was an error adding #{product.title} to cart" }
        format.json { render json: @line_item.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /line_items/1 or /line_items/1.json
  def update
    respond_to do |format|
      if @line_item.update(line_item_params)
        format.html { redirect_to @line_item, notice: "Line item was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @line_item }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @line_item.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /line_items/1 or /line_items/1.json
  def destroy
    product_name = @line_item.product.title
    @line_item.destroy!

    respond_to do |format|
      format.html { redirect_to store_index_path, notice: "#{product_name} was removed from cart", status: :see_other }
      format.json { head :no_content }
    end
  end

  def decrease_quantity
    product_name = @line_item.product.title

    @line_item.quantity -= 1
    respond_to do |format|
      if @line_item.quantity > 0 && @line_item.save
        format.turbo_stream
        format.html { redirect_to store_index_path, status: :see_other }
        format.json { render :show, status: :ok, location: store_index_path }
      elsif @line_item.quantity <= 0 && @line_item.destroy
        format.turbo_stream
        format.html { redirect_to store_index_path, notice: "#{product_name} was removed from cart", status: :see_other }
        format.json { head :no_content }
      else
        format.html { redirect_to store_index_path, notice: "There was an error changing quantity", status: :unprocessable_entity }
        format.json { render json: @line_item.errors, status: :unprocessable_entity }
      end
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_line_item
      @line_item = LineItem.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def line_item_params
      params.expect(line_item: [ :product_id ])
    end
end
