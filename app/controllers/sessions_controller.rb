class SessionsController < ApplicationController
  def new
  end

  def create
    user = User.find_by("email" => params["email"])

    if user.nil?
      flash["notice"] = "No account found with that email."
      redirect_to "/login"
    elsif user.authenticate(params["password"])
      session["user_id"] = user.id
      flash["notice"] = "Welcome back, #{user.first_name}!"
      redirect_to "/posts"
    else
      flash["notice"] = "Incorrect password."
      redirect_to "/login"
    end
  end

  def destroy
    session["user_id"] = nil
    flash["notice"] = "You have been logged out."
    redirect_to "/login"
  end
end
