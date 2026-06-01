class Product < ApplicationRecord
  include Notifications

  has_one_attached :featured_image
  has_rich_text :description
  has_and_belongs_to_many :categories
  has_many :subscribers, dependent: :destroy

  validates :name, presence: :true
  validates :price, presence: true, numericality: { greater_than_or_equal_to: 0 }
  validates :inventory_count, numericality: { greater_that_or_equal_to: 0 }

  after_update_commit :notify_subscribers, if: :back_in_stock?

  def back_in_stock?
    inventory_count_previously_was.zero? && inventory_count.positive?
  end

  def notify_subscribers
    subscribers.each do |subscriber|
      ProductMailer.with(product: self, subscriber: subscriber).in_stock.deliver_later
    end
  end

  scope :by_name, ->(query) {
  where("products.name LIKE ?", "%#{sanitize_sql_like(query)}%") if query.present?
  }

  scope :by_category, ->(category_id) {
    joins(:categories).where(categories: { id: category_id }).distinct if category_id.present?
  }

  scope :in_stock, -> { where("inventory_count > 0") }
  scope :out_of_stock, -> { where(inventory_count: 0) }

  scope :by_stock, ->(status) {
    case status
    when "in_stock" then in_stock
    when "out_of_stock" then out_of_stock
    else all
    end
  }
end
