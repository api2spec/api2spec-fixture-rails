# frozen_string_literal: true

require 'rails_helper'

RSpec.describe "Health API", type: :request do
  describe "GET /health" do
    it "returns ok status with version" do
      get "/health"

      expect(response).to have_http_status(:ok)

      json = JSON.parse(response.body)
      expect(json["status"]).to eq("ok")
      expect(json["version"]).to eq("0.1.0")
    end
  end

  describe "GET /health/ready" do
    it "returns ready status with version" do
      get "/health/ready"

      expect(response).to have_http_status(:ok)

      json = JSON.parse(response.body)
      expect(json["status"]).to eq("ready")
      expect(json["version"]).to eq("0.1.0")
    end
  end
end
