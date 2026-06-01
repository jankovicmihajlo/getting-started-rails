class ProductsController < ApplicationController
  allow_unauthenticated_access only: %i[ index show ]
  before_action :set_product, only: %i[ show edit update destroy ]
  def index
    @categories = Category.order(:name)
    @products = Product
      .includes(:categories, featured_image_attachment: :blob)
      .by_name(params[:q])
      .by_category(params[:category_id])
      .by_stock(params[:stock])
      .order(:name)
  end

  def show
  end

  def new
    @product = Product.new
  end

  def create
    @product = Product.new(product_params)
    if @product.save
      redirect_to @product
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @product.update(product_params)
      redirect_to @product
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @product.destroy
    redirect_to products_path, status: :see_other
  end

    private
      def set_product
        @product = Product.find(params[:id])
      end

      def product_params
        params.expect(product: [ :name, :price, :description, :featured_image, :inventory_count, { category_ids: [] } ])
      end
end
