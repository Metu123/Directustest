# API Documentation for Blog Platform

## Overview

This document provides a comprehensive mapping of the database tables to API endpoints for the blog platform. It includes detailed field descriptions, relationship diagrams, example API calls, query parameter examples, authentication flow documentation, and common API patterns and best practices.

## Database Tables and API Endpoints

### Authors

- **Table Name**: `authors`
- **API Endpoint**: `/authors`
- **Methods**: 
  - `GET /authors`: Retrieve a list of authors.
  - `POST /authors`: Create a new author.
  - `GET /authors/{id}`: Retrieve a specific author by ID.
  - `PUT /authors/{id}`: Update an existing author.
  - `DELETE /authors/{id}`: Delete an author.

#### Fields:
- `id`: Integer, Primary Key
- `name`: String, Author's name
- `email`: String, Author's email
- `created_at`: Timestamp, Record creation time
- `updated_at`: Timestamp, Record update time

### Posts

- **Table Name**: `posts`
- **API Endpoint**: `/posts`
- **Methods**: 
  - `GET /posts`: Retrieve a list of posts.
  - `POST /posts`: Create a new post.
  - `GET /posts/{id}`: Retrieve a specific post by ID.
  - `PUT /posts/{id}`: Update an existing post.
  - `DELETE /posts/{id}`: Delete a post.

#### Fields:
- `id`: Integer, Primary Key
- `title`: String, Post title
- `content`: Text, Post content
- `author_id`: Integer, Foreign Key (references `authors.id`)
- `category_id`: Integer, Foreign Key (references `categories.id`)
- `created_at`: Timestamp, Record creation time
- `updated_at`: Timestamp, Record update time

### Categories

- **Table Name**: `categories`
- **API Endpoint**: `/categories`
- **Methods**: 
  - `GET /categories`: Retrieve a list of categories.
  - `POST /categories`: Create a new category.
  - `GET /categories/{id}`: Retrieve a specific category by ID.
  - `PUT /categories/{id}`: Update an existing category.
  - `DELETE /categories/{id}`: Delete a category.

#### Fields:
- `id`: Integer, Primary Key
- `name`: String, Category name
- `created_at`: Timestamp, Record creation time
- `updated_at`: Timestamp, Record update time

### Tags

- **Table Name**: `tags`
- **API Endpoint**: `/tags`
- **Methods**: 
  - `GET /tags`: Retrieve a list of tags.
  - `POST /tags`: Create a new tag.
  - `GET /tags/{id}`: Retrieve a specific tag by ID.
  - `PUT /tags/{id}`: Update an existing tag.
  - `DELETE /tags/{id}`: Delete a tag.

#### Fields:
- `id`: Integer, Primary Key
- `name`: String, Tag name
- `created_at`: Timestamp, Record creation time
- `updated_at`: Timestamp, Record update time

### Comments

- **Table Name**: `comments`
- **API Endpoint**: `/comments`
- **Methods**: 
  - `GET /comments`: Retrieve a list of comments.
  - `POST /comments`: Create a new comment.
  - `GET /comments/{id}`: Retrieve a specific comment by ID.
  - `PUT /comments/{id}`: Update an existing comment.
  - `DELETE /comments/{id}`: Delete a comment.

#### Fields:
- `id`: Integer, Primary Key
- `post_id`: Integer, Foreign Key (references `posts.id`)
- `author_id`: Integer, Foreign Key (references `authors.id`)
- `content`: Text, Comment content
- `created_at`: Timestamp, Record creation time
- `updated_at`: Timestamp, Record update time

### Media

- **Table Name**: `media`
- **API Endpoint**: `/media`
- **Methods**: 
  - `GET /media`: Retrieve a list of media files.
  - `POST /media`: Upload a new media file.
  - `GET /media/{id}`: Retrieve a specific media file by ID.
  - `DELETE /media/{id}`: Delete a media file.

#### Fields:
- `id`: Integer, Primary Key
- `url`: String, URL of the media file
- `type`: String, Type of media (image, video, etc.)
- `created_at`: Timestamp, Record creation time
- `updated_at`: Timestamp, Record update time

## Relationship Diagrams

- Authors to Posts: One-to-Many
- Posts to Comments: One-to-Many
- Posts to Categories: Many-to-One
- Posts to Tags: Many-to-Many (through a join table)

## Example API Calls

### Retrieve All Posts

```bash
curl -X GET http://localhost:3000/posts
```

### Create a New Post

```bash
curl -X POST http://localhost:3000/posts -H "Content-Type: application/json" -d '{"title": "New Post", "content": "Post content", "author_id": 1, "category_id": 1}'
```

## Query Parameter Examples

- **Filtering**: `GET /posts?author_id=1`
- **Sorting**: `GET /posts?sort=created_at`
- **Pagination**: `GET /posts?page=1&limit=10`

## Authentication Flow

1. User logs in with credentials.
2. Server validates credentials and returns a JWT token.
3. User includes the JWT token in the Authorization header for subsequent requests.

## Common API Patterns and Best Practices

- Use RESTful conventions for endpoints.
- Implement proper error handling and status codes.
- Secure sensitive endpoints with authentication.
- Document all endpoints and their expected inputs/outputs.