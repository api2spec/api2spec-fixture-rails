# frozen_string_literal: true

require 'rails_helper'

RSpec.describe "Users API", type: :request do
  describe "GET /users" do
    it "returns a list of users" do
      get "/users"

      expect(response).to have_http_status(:ok)

      json = JSON.parse(response.body)
      expect(json).to be_an(Array)
      expect(json.size).to eq(2)
      expect(json.first).to include("id", "name", "email")
    end
  end

  describe "GET /users/:id" do
    context "when requesting a user" do
      it "returns the user" do
        get "/users/1"

        expect(response).to have_http_status(:ok)

        json = JSON.parse(response.body)
        expect(json["id"]).to eq(1)
        expect(json["name"]).to eq("Sample User")
        expect(json["email"]).to eq("user@example.com")
      end
    end

    context "with a different user id" do
      it "returns the user with the correct id" do
        get "/users/42"

        expect(response).to have_http_status(:ok)

        json = JSON.parse(response.body)
        expect(json["id"]).to eq(42)
      end
    end

    context "when user does not exist" do
      it "returns 404 not found" do
        get "/users/999"

        expect(response).to have_http_status(:not_found)

        json = JSON.parse(response.body)
        expect(json["error"]).to eq("User not found")
      end
    end
  end

  describe "POST /users" do
    context "with valid parameters" do
      it "creates a user and returns 201" do
        post "/users", params: { name: "John Doe", email: "john@example.com" }

        expect(response).to have_http_status(:created)

        json = JSON.parse(response.body)
        expect(json["id"]).to eq(1)
        expect(json["name"]).to eq("John Doe")
        expect(json["email"]).to eq("john@example.com")
      end
    end

    context "with partial parameters" do
      it "creates a user with only name" do
        post "/users", params: { name: "Jane" }

        expect(response).to have_http_status(:created)

        json = JSON.parse(response.body)
        expect(json["name"]).to eq("Jane")
        expect(json["id"]).to eq(1)
      end
    end

    context "with missing required fields" do
      it "returns 422 unprocessable entity when name is missing" do
        post "/users", params: { email: "test@example.com" }

        expect(response).to have_http_status(:unprocessable_entity)

        json = JSON.parse(response.body)
        expect(json["error"]).to eq("Validation failed")
        expect(json["details"]).to include("Name is required")
      end

      it "returns 422 unprocessable entity when no params provided" do
        post "/users", params: {}

        expect(response).to have_http_status(:unprocessable_entity)

        json = JSON.parse(response.body)
        expect(json["error"]).to eq("Validation failed")
      end
    end

    context "with invalid JSON" do
      it "returns 400 bad request" do
        post "/users",
             params: "not valid json",
             headers: { "CONTENT_TYPE" => "application/json" }

        expect(response).to have_http_status(:bad_request)
      end
    end
  end

  describe "PATCH /users/:id" do
    context "with valid parameters" do
      it "updates a user and returns 200" do
        patch "/users/5", params: { name: "Updated Name", email: "updated@example.com" }

        expect(response).to have_http_status(:ok)

        json = JSON.parse(response.body)
        expect(json["id"]).to eq(5)
        expect(json["name"]).to eq("Updated Name")
        expect(json["email"]).to eq("updated@example.com")
      end

      it "updates only the name" do
        patch "/users/10", params: { name: "New Name" }

        expect(response).to have_http_status(:ok)

        json = JSON.parse(response.body)
        expect(json["id"]).to eq(10)
        expect(json["name"]).to eq("New Name")
      end
    end

    context "when user does not exist" do
      it "returns 404 not found" do
        patch "/users/999", params: { name: "Updated Name" }

        expect(response).to have_http_status(:not_found)

        json = JSON.parse(response.body)
        expect(json["error"]).to eq("User not found")
      end
    end
  end

  describe "DELETE /users/:id" do
    context "when user exists" do
      it "deletes a user and returns 204 no content" do
        delete "/users/1"

        expect(response).to have_http_status(:no_content)
        expect(response.body).to be_empty
      end
    end

    context "when user does not exist" do
      it "returns 404 not found" do
        delete "/users/999"

        expect(response).to have_http_status(:not_found)

        json = JSON.parse(response.body)
        expect(json["error"]).to eq("User not found")
      end
    end
  end

  describe "GET /users/:id/posts" do
    it "returns posts for a specific user" do
      get "/users/7/posts"

      expect(response).to have_http_status(:ok)

      json = JSON.parse(response.body)
      expect(json).to be_an(Array)
      expect(json.first["userId"]).to eq(7)
      expect(json.first["title"]).to eq("User Post")
      expect(json.first["body"]).to eq("Content")
    end
  end
end
