class UsersController < ApplicationController
	before_action :require_authentication

	def show
		@user = current_user
	end
end
