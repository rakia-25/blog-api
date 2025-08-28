class Api::V1::PostsController < ApplicationController
    before_action :authorize_request, except: [:index, :show]
    def index
        posts = Post.includes(:user).all
        render json: posts, include: :user
    end
    
    def show
        post = Post.find(params[:id])
        render json: post, include: [:user, :comments]
    end
    
    def create
        post = @current_user.posts.build(post_params)
    
        post.user = User.first  

        if post.save
          render json: post, status: :created
        else
          render json: { errors: post.errors.full_messages }, status: :unprocessable_entity
        end
    end
    
    def update
        post = Post.find(params[:id])
        if post.update(post_params)
          render json: post
        else
          render json: { errors: post.errors.full_messages }, status: :unprocessable_entity
        end
    end
    
    def destroy
        post = Post.find(params[:id])
        post.destroy
        head :no_content
    end
    private
    def post_params
        params.require(:post).permit(:title, :body, :published)
    end
end
