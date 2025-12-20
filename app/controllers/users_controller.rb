class UsersController < ApplicationController
    def new 
        @user = User.new
    end


    def create
        @user = User.new(set_user)
        if @user.save
            redirect_to homes_path
        else
            puts @user.errors.full_messages
            render :new, status: :unprocessable_entity
        end
    end


    private


    def set_user
        params.require(:user).permit(:name, :password, :password_confirmation, :email, :phone, :role)
    end

    
end
