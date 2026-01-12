class UsersController < ApplicationController
  def index
    render json: [
      { id: 1, name: 'Alice', email: 'alice@example.com' },
      { id: 2, name: 'Bob', email: 'bob@example.com' }
    ]
  end

  def show
    render json: { id: params[:id].to_i, name: 'Sample User', email: 'user@example.com' }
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
