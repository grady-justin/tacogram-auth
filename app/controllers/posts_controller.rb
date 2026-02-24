class PostsController < ApplicationController

  def index
    if @current_user.nil?
      flash["notice"] = "You must be logged in to view posts."
      redirect_to "/login"
    else
      @posts = Post.all
    end
  end

  def new
    if @current_user.nil?
      flash["notice"] = "You must be logged in to create a post."
      redirect_to "/login"
    end
  end

  def create
    if @current_user.nil?
      flash["notice"] = "You must be logged in to create a post."
      redirect_to "/login"
    else
      @post = Post.new
      @post["body"] = params["body"]
      @post["image"] = params["image"]
      @post.user = @current_user
      @post.save
      redirect_to "/posts"
    end
  end
end