# api2spec-fixture-rails

A minimal Rails API-only application for testing api2spec Rails plugin.

## Docker Development

### Build and Run

```bash
# Build the Docker image
docker compose build

# Run the API server
docker compose up app

# Or run in detached mode
docker compose up -d app
```

### Interactive Development

```bash
# Start a development shell
docker compose run --rm dev

# Inside the container, you can run:
rails server -b 0.0.0.0 -p 8080
rails routes
rails console
```

### Testing the API

```bash
# Health check
curl http://localhost:8080/health
curl http://localhost:8080/health/ready

# Users
curl http://localhost:8080/users
curl http://localhost:8080/users/1
curl -X POST http://localhost:8080/users -H "Content-Type: application/json" -d '{"name":"Test","email":"test@example.com"}'
curl -X PATCH http://localhost:8080/users/1 -H "Content-Type: application/json" -d '{"name":"Updated"}'
curl -X DELETE http://localhost:8080/users/1
curl http://localhost:8080/users/1/posts

# Posts
curl http://localhost:8080/posts
curl http://localhost:8080/posts/1
curl -X POST http://localhost:8080/posts -H "Content-Type: application/json" -d '{"userId":1,"title":"New Post","body":"Content"}'
```

### View Routes

```bash
docker compose run --rm dev rails routes
```

## API Endpoints

| Method | Path              | Controller#Action   |
|--------|-------------------|---------------------|
| GET    | /health           | health#index        |
| GET    | /health/ready     | health#ready        |
| GET    | /users            | users#index         |
| POST   | /users            | users#create        |
| GET    | /users/:id        | users#show          |
| PATCH  | /users/:id        | users#update        |
| PUT    | /users/:id        | users#update        |
| DELETE | /users/:id        | users#destroy       |
| GET    | /users/:id/posts  | users#posts         |
| GET    | /posts            | posts#index         |
| POST   | /posts            | posts#create        |
| GET    | /posts/:id        | posts#show          |
