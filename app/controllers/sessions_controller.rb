class SessionsController < ApplicationController
   def create
      user = User.find_by(email: params[:email])

      if user.nil?
        puts "email nao encontrado"
        redirect_to new_session_path
      end

      unless user&.authenticate(params[:password])
        puts "senha errada"
        redirect_to new_session_path
      end

      session[:user_id] = user.id
      redirect_to homes_path
   end


   def new

   end
end
