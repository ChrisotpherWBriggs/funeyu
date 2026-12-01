class UsersController < ApplicationController


	def new

		@user = User.new

	end


	def create
	  @user = User.new(user_params)

	  if @user.save
	    reset_session
	    session[:user_id] = @user.id

	    flash[:notice] = "Welcome to Funeyu, #{@user.username}!"
	    redirect_to articles_path
	  else
	    render :new, status: :unprocessable_content
	  end
	end

	def edit
		@user = User.find(params[:id])
	end

	def update
		@user = User.find(params[:id])
		if @user.update(users_params)
			flash[:notice] = "Account Successfully Updated"
			reditect_to articles_path
		else
			render :edit, status: :unprocessable_content
		end
	end

	private

	def user_params

		params.require(:user).permit(:username, :email, :password, :password_confirmation)

	end
end