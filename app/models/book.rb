class Book < ApplicationRecord

    belongs_to :user, optional: true

    validates :title, presence: true, length: { maximum: 255 }
    validates :description, presence: true, length: { maximum: 1000 }

    def rented?
        status == "Rented"
    end

    def set_rented
        self.last_rented = Time.now
        self.user = Current.user
        self.status = "Rented"
    end

    def set_returned
        self.status = "Available"
        self.user = nil
    end
end
