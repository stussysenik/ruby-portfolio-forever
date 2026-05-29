module Content
  class LikeGroup
    attr_reader :title, :items, :order

    def initialize(title:, items:, order:)
      @title = title
      @items = items
      @order = order
    end
  end
end
