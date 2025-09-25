class BooksController < ApplicationController
    skip_before_action :require_authentication, only: [:index, :show]
    before_action :set_book, only: [:show, :edit, :update, :destroy, :rent, :return]

    def return
        authorize @book, :return?
        if @book.rented? && @book.user == Current.user
            @book.set_returned
            if @book.save
                ActivityLog.create!(user_email: current_user.email_address, action: "return", record_type: "Book", record_id: @book.id, description: "Book '#{@book.title}' returned by #{current_user.email_address}")
                redirect_to @book, notice: "Book returned successfully."
            else
                redirect_to @book, alert: "Failed to return the book."
            end
        else
            redirect_to @book, alert: "You cannot return this book."
        end
    end

    def index
        authorize Book
        @books = Book.all
    end

    def show
        authorize @book
        @user = current_user
    end

    def rent
        authorize @book, :rent?
        if !@book.rented?
            @book.set_rented
            if @book.save
                ActivityLog.create!(user_email: current_user.email_address, action: "rent", record_type: "Book", record_id: @book.id, description: "Book '#{@book.title}' rented by #{current_user.email_address}")
                redirect_to @book, notice: "You have successfully rented the book."
            else
                redirect_to @book, alert: "Failed to rent the book."
            end
        else
            redirect_to @book, alert: "Book is not available for rent."
        end
    end

    def new
        authorize Book
        @book = Book.new
    end

    def create
        authorize Book
        @book = Book.new(book_params)
        @book.status = "Available"

        if @book.save
            ActivityLog.create!(user_email: current_user.email_address, action: "create", record_type: "Book", record_id: @book.id, description: "Book '#{@book.title}' created by #{current_user.email_address}")
            redirect_to @book, status: :see_other
        else
            render :new, status: :unprocessable_entity
        end
    end

    def edit
        authorize @book
    end

    def update
        authorize @book
        if @book.update(book_params)
            ActivityLog.create!(user_email: current_user.email_address, action: "update", record_type: "Book", record_id: @book.id, description: "Book '#{@book.title}' updated by #{current_user.email_address}.")
            redirect_to @book
        else
            render :edit, status: :unprocessable_entity
        end
    end

    def destroy
        authorize @book
        ActivityLog.create!(user_email: current_user.email_address, action: "destroy", record_type: "Book", record_id: @book.id, description: "Book '#{@book.title}' deleted by #{current_user.email_address}")
        @book.destroy
        redirect_to books_path
    end

    private

    def set_book
        @book = Book.find(params[:id])
    end

    def book_params
        params.require(:book).permit(:title, :description)
    end
end
