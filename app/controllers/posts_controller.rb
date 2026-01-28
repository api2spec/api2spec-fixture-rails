class PostsController < ApplicationController
  def index
    render json: [
      { id: 1, userId: 1, title: 'First Post', body: 'Hello world' },
      { id: 2, userId: 1, title: 'Second Post', body: 'Another post' }
    ]
  end

  def show
    post_id = params[:id].to_i
    if post_id == 999
      render json: { error: 'Post not found' }, status: :not_found
    else
      render json: { id: post_id, userId: 1, title: 'Sample Post', body: 'Post body' }
    end
  end

  def create
    unless params[:title].present?
      return render json: { error: 'Validation failed', details: ['Title is required'] }, status: :unprocessable_entity
    end

    data = params.permit(:userId, :title, :body).to_h.merge(id: 1)
    data[:userId] = data[:userId].to_i if data[:userId].present?
    render json: data, status: :created
  end
end
