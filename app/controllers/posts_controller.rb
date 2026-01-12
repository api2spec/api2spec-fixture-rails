class PostsController < ApplicationController
  def index
    render json: [
      { id: 1, userId: 1, title: 'First Post', body: 'Hello world' },
      { id: 2, userId: 1, title: 'Second Post', body: 'Another post' }
    ]
  end

  def show
    render json: { id: params[:id].to_i, userId: 1, title: 'Sample Post', body: 'Post body' }
  end

  def create
    data = params.permit(:userId, :title, :body).to_h.merge(id: 1)
    render json: data, status: :created
  end
end
