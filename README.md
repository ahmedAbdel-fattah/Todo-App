# Full Stack Todo Application

A complete full-stack todo application built with Laravel (backend) and Next.js (frontend).

## Features

- User authentication (register/login)
- Create, read, update, and delete tasks
- Drag and drop tasks between columns
- Search tasks
- Responsive design with Material-UI

## Tech Stack

### Backend
- Laravel 10
- Laravel Sanctum for authentication
- MySQL database

### Frontend
- Next.js 13
- React Query for data fetching
- Material-UI for components
- React Beautiful DnD for drag and drop

## Setup Instructions

### Prerequisites
- Node.js 16+
- PHP 8.1+
- Composer
- MySQL

### Backend Setup
1. Navigate to the `backend` directory
2. Copy `.env.example` to `.env` and configure your database
3. Run `composer install`
4. Run `php artisan migrate`
5. Run `php artisan db:seed`
6. Run `php artisan serve`

### Frontend Setup
1. Navigate to the `frontend` directory
2. Run `npm install`
3. Create a `.env.local` file with `NEXT_PUBLIC_API_URL=http://localhost:8000`
4. Run `npm run dev`

## Default Login
- Email: `demo@example.com`
- Password: `password`

## API Endpoints
- `POST /api/register` - User registration
- `POST /api/login` - User login
- `GET /api/tasks` - Get all tasks
- `POST /api/tasks` - Create a new task
- `PUT /api/tasks/{id}` - Update a task
- `DELETE /api/tasks/{id}` - Delete a task
- `POST /api/tasks/reorder` - Reorder tasks