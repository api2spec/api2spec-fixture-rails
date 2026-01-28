# frozen_string_literal: true

require 'rails_helper'

RSpec.describe "Posts API", type: :request do
  describe "GET /posts" do
    it "returns a list of posts" do
      get "/posts"

      expect(response).to have_http_status(:ok)

      json = JSON.parse(response.body)
      expect(json).to be_an(Array)
      expect(json.size).to eq(2)
      expect(json.first).to include("id", "userId", "title", "body")
    end

    it "returns posts with expected content" do
      get "/posts"

      json = JSON.parse(response.body)
      first_post = json.first

      expect(first_post["id"]).to eq(1)
      expect(first_post["userId"]).to eq(1)
      expect(first_post["title"]).to eq("First Post")
      expect(first_post["body"]).to eq("Hello world")
    end
  end

  describe "GET /posts/:id" do
    context "when requesting a post" do
      it "returns the post" do
        get "/posts/1"

        expect(response).to have_http_status(:ok)

        json = JSON.parse(response.body)
        expect(json["id"]).to eq(1)
        expect(json["userId"]).to eq(1)
        expect(json["title"]).to eq("Sample Post")
        expect(json["body"]).to eq("Post body")
      end
    end

    context "with a different post id" do
      it "returns the post with the correct id" do
        get "/posts/99"

        expect(response).to have_http_status(:ok)

        json = JSON.parse(response.body)
        expect(json["id"]).to eq(99)
      end
    end

    context "when post does not exist" do
      it "returns 404 not found" do
        get "/posts/999"

        expect(response).to have_http_status(:not_found)

        json = JSON.parse(response.body)
        expect(json["error"]).to eq("Post not found")
      end
    end
  end

  describe "POST /posts" do
    context "with valid parameters" do
      it "creates a post and returns 201" do
        post "/posts", params: { userId: 5, title: "New Post", body: "Post content" }

        expect(response).to have_http_status(:created)

        json = JSON.parse(response.body)
        expect(json["id"]).to eq(1)
        expect(json["userId"]).to eq(5)
        expect(json["title"]).to eq("New Post")
        expect(json["body"]).to eq("Post content")
      end
    end

    context "with minimal parameters" do
      it "creates a post with only title" do
        post "/posts", params: { title: "Just a Title" }

        expect(response).to have_http_status(:created)

        json = JSON.parse(response.body)
        expect(json["title"]).to eq("Just a Title")
        expect(json["id"]).to eq(1)
      end
    end

    context "with missing required fields" do
      it "returns 422 unprocessable entity when title is missing" do
        post "/posts", params: { userId: 1, body: "Some content" }

        expect(response).to have_http_status(:unprocessable_entity)

        json = JSON.parse(response.body)
        expect(json["error"]).to eq("Validation failed")
        expect(json["details"]).to include("Title is required")
      end

      it "returns 422 unprocessable entity when no params provided" do
        post "/posts", params: {}

        expect(response).to have_http_status(:unprocessable_entity)

        json = JSON.parse(response.body)
        expect(json["error"]).to eq("Validation failed")
      end
    end

    context "with invalid JSON" do
      it "returns 400 bad request" do
        post "/posts",
             params: "not valid json",
             headers: { "CONTENT_TYPE" => "application/json" }

        expect(response).to have_http_status(:bad_request)
      end
    end
  end
end
