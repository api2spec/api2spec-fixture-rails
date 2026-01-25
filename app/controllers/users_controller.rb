class UsersController < ApplicationController
  def index
    render json: [
      { id: 1, name: 'Alice', email: 'alice@example.com' },
      { id: 2, name: 'Bob', email: 'bob@example.com' }
    ]
  end

  def show
    user_id = params[:id].to_i
    if user_id == 999
      render json: { error: 'User not found' }, status: :not_found
    else
      render json: { id: user_id, name: 'Sample User', email: 'user@example.com' }
    end
  end

  def create
    data = params.permit(:name, :email).to_h.merge(id: 1)
    render json: data, status: :created
  end

  def update
    data = params.permit(:name, :email).to_h.merge(id: params[:id].to_i)
    render json: data
  end

  def destroy
    head :no_content
  end

  def posts
    render json: [{ id: 1, userId: params[:id].to_i, title: 'User Post', body: 'Content' }]
  end
end
