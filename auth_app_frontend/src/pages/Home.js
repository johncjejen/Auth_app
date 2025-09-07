import React from 'react';
import {
  Container,
  Typography,
  Paper,
  Box,
  Card,
  CardContent,
} from '@mui/material';
import { useAuth } from '../contexts/AuthContext';

const Home = () => {
  const { user } = useAuth();

  return (
    <Container maxWidth="md" sx={{ mt: 4 }}>
      <Typography variant="h3" component="h1" gutterBottom align="center">
        Welcome to Auth App
      </Typography>
      
      <Paper elevation={3} sx={{ p: 4, mt: 4 }}>
        <Typography variant="h5" gutterBottom>
          Hello, {user?.email}!
        </Typography>
        
        <Typography variant="body1" paragraph>
          You are logged in as a <strong>{user?.role}</strong>.
        </Typography>
        
        <Box sx={{ mt: 3 }}>
          <Card>
            <CardContent>
              <Typography variant="h6" gutterBottom>
                Your Account Information
              </Typography>
              <Typography variant="body2" color="text.secondary">
                <strong>Email:</strong> {user?.email}
              </Typography>
              <Typography variant="body2" color="text.secondary">
                <strong>Role:</strong> {user?.role}
              </Typography>
              <Typography variant="body2" color="text.secondary">
                <strong>User ID:</strong> {user?.id}
              </Typography>
            </CardContent>
          </Card>
        </Box>
        
        {user?.role === 'admin' && (
          <Box sx={{ mt: 3 }}>
            <Card>
              <CardContent>
                <Typography variant="h6" gutterBottom>
                  Admin Features
                </Typography>
                <Typography variant="body2" color="text.secondary">
                  As an admin, you have access to the admin dashboard where you can:
                </Typography>
                <ul>
                  <li>View all users</li>
                  <li>Edit user information</li>
                  <li>Delete users</li>
                  <li>Manage user roles</li>
                </ul>
              </CardContent>
            </Card>
          </Box>
        )}
      </Paper>
    </Container>
  );
};

export default Home;
