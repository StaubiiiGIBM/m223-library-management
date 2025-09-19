class Book < ApplicationRecord

    belongs_to :user

    validates :title, presence: true
    validates :description, presence: true
    validates :status, presence: true

    def rented?
        status == "Rented"
    end

    def set_rented
        self.last_rented = Time.now
        self.status = "Rented"
    end

    def set_returned
        self.status = "Available"
    end
end
