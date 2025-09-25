class UsersController < ApplicationController
	before_action :require_authentication
	
	def rented_books
		@books = Array(Book.where(user: current_user, status: "Rented"))
	end

	def show
		@user = current_user
	end
end
