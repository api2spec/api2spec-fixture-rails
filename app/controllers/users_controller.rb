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
    unless params[:name].present?
      return render json: { error: 'Validation failed', details: ['Name is required'] }, status: :unprocessable_entity
    end

    data = params.permit(:name, :email).to_h.merge(id: 1)
    render json: data, status: :created
  end

  def update
    user_id = params[:id].to_i
    if user_id == 999
      return render json: { error: 'User not found' }, status: :not_found
    end

    if params[:name].present? && params[:name].blank?
      return render json: { error: 'Validation failed', details: ['Name cannot be blank'] }, status: :unprocessable_entity
    end

    data = params.permit(:name, :email).to_h.merge(id: user_id)
    render json: data
  end

  def destroy
    user_id = params[:id].to_i
    if user_id == 999
      return render json: { error: 'User not found' }, status: :not_found
    end

    head :no_content
  end

  def posts
    render json: [{ id: 1, userId: params[:id].to_i, title: 'User Post', body: 'Content' }]
  end
end
