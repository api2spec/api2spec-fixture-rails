class HealthController < ApplicationController
  def index
    render json: { status: 'ok', version: '0.1.0' }
  end

  def ready
    render json: { status: 'ready', version: '0.1.0' }
  end
end
