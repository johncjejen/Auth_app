# Full-Stack Authentication App

A complete full-stack web application with Rails 8.x backend API and React frontend, featuring JWT authentication, role-based access control, and user management.

## Architecture

- **Backend**: Ruby on Rails 8.x (API mode)
- **Frontend**: React with Material-UI
- **Database**: PostgreSQL
- **Authentication**: Devise with JWT tokens
- **Authorization**: Role-based (admin/user)

## Features

### Backend (Rails API)
- JWT-based authentication using Devise
- User model with role-based access (admin/user)
- Protected API endpoints
- User management (CRUD operations for admins)
- CORS configuration for frontend integration

### Frontend (React)
- Material-UI components for modern UI
- Protected routes with role-based access
- Login/Signup forms
- Admin dashboard for user management
- JWT token management with automatic refresh
- Responsive design

## Project Structure

```
Dev/
├── auth_app/                 # Rails backend
│   ├── app/
│   │   ├── controllers/
│   │   │   └── api/v1/      # API controllers
│   │   └── models/          # User model with Devise
│   ├── config/              # Rails configuration
│   └── db/                  # Database migrations
└── auth_app_frontend/       # React frontend
    ├── src/
    │   ├── components/      # Reusable components
    │   ├── contexts/        # React contexts (Auth)
    │   ├── pages/           # Page components
    │   └── services/        # API service layer
    └── public/              # Static assets
```

## Setup Instructions

### Prerequisites

- Ruby 3.2.2 or higher
- Rails 8.x
- Node.js 16+ and npm
- PostgreSQL

### Backend Setup (Rails)

1. **Navigate to the Rails app directory:**
   ```bash
   cd auth_app
   ```

2. **Install dependencies:**
   ```bash
   bundle install
   ```

3. **Set up environment variables:**
   ```bash
   cp env.example .env
   ```
   
   Edit `.env` and configure:
   - Database credentials
   - JWT secret key (generate a secure random string)

4. **Set up the database:**
   ```bash
   rails db:create
   rails db:migrate
   ```

5. **Create the first admin user:**
   ```bash
   rails console
   ```
   
   In the Rails console:
   ```ruby
   User.create!(
     email: 'admin@example.com',
     password: 'password123',
     password_confirmation: 'password123',
     role: 'admin'
   )
   ```

6. **Start the Rails server:**
   ```bash
   rails server -p 3001
   ```

   The API will be available at `http://localhost:3001`

### Frontend Setup (React)

1. **Navigate to the React app directory:**
   ```bash
   cd auth_app_frontend
   ```

2. **Install dependencies:**
   ```bash
   npm install
   ```

3. **Set up environment variables:**
   ```bash
   cp env.example .env
   ```
   
   Edit `.env` and configure the API URL if needed.

4. **Start the React development server:**
   ```bash
   npm start
   ```

   The frontend will be available at `http://localhost:3000`

## API Endpoints

### Authentication
- `POST /api/v1/login` - User login
- `POST /api/v1/signup` - User registration
- `DELETE /api/v1/logout` - User logout

### User Management (Admin only)
- `GET /api/v1/users` - List all users
- `GET /api/v1/users/:id` - Get user details
- `PUT /api/v1/users/:id` - Update user
- `DELETE /api/v1/users/:id` - Delete user

## Usage

### User Roles

1. **User Role**: Can access the home page and view their profile
2. **Admin Role**: Can access all user features plus:
   - Admin dashboard
   - View all users
   - Edit user information
   - Delete users
   - Manage user roles

### Authentication Flow

1. **Login**: Users can log in with email and password
2. **JWT Token**: Upon successful login, a JWT token is stored in localStorage
3. **Protected Routes**: All protected routes check for valid JWT token
4. **Role-based Access**: Admin routes require admin role
5. **Logout**: Clears JWT token and redirects to login

### Creating Admin Users

Admin users can be created in two ways:

1. **Via Rails Console** (as shown in setup)
2. **Via Signup Form**: The signup form allows selecting admin role

## Environment Variables

### Backend (.env)
```env
DATABASE_URL=postgresql://username:password@localhost:5432/auth_app_development
DEVISE_JWT_SECRET_KEY=your_super_secret_jwt_key_here
RAILS_ENV=development
```

### Frontend (.env)
```env
REACT_APP_API_URL=http://localhost:3001/api/v1
```

## Security Features

- JWT token-based authentication
- Password hashing with bcrypt
- CORS configuration
- Role-based authorization
- Protected API endpoints
- Token expiration handling
- Secure token storage

## Development

### Running Both Applications

1. **Terminal 1 - Rails Backend:**
   ```bash
   cd auth_app
   rails server -p 3001
   ```

2. **Terminal 2 - React Frontend:**
   ```bash
   cd auth_app_frontend
   npm start
   ```

### Testing the Application

1. Visit `http://localhost:3000`
2. Create a new account or use the admin account
3. Test different user roles and permissions
4. Try accessing admin features with different roles

## Troubleshooting

### Common Issues

1. **Database Connection**: Ensure PostgreSQL is running and credentials are correct
2. **CORS Errors**: Check that the Rails server is running on port 3001
3. **JWT Errors**: Verify the JWT secret key is set correctly
4. **Port Conflicts**: Ensure ports 3000 and 3001 are available

### Logs

- Rails logs: Check `auth_app/log/development.log`
- React logs: Check browser console and terminal output

## Production Deployment

For production deployment:

1. Set `RAILS_ENV=production`
2. Configure production database
3. Set secure JWT secret key
4. Build React app: `npm run build`
5. Configure web server (Nginx, Apache)
6. Set up SSL certificates
7. Configure environment variables securely

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Add tests if applicable
5. Submit a pull request

## License

This project is open source and available under the MIT License.