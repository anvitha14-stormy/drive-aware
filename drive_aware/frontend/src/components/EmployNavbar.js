import React from 'react';
import { Link } from 'react-router-dom';
import LogoutButton from './LogoutButton';
import { Button } from '@mui/material';


const EmployNavbar = () => {
    return (
        <nav style={{ 
            display: 'flex', 
            flexDirection: 'column', 
            gap: '20px', 
            padding: '20px', 
            background: '#f0f0f0', 
            height: '100vh', 
            width: '250px', 
            position: 'fixed',
            overflowY: 'auto' 
            }}>

            <Link to="/employee/EmployDash"style={linkStyle}>Dashboard</Link>
            <Link to="/employee/Service"style={linkStyle}>Services</Link>
            <Link to="/employee/JobCard"style={linkStyle}>Job Card</Link>
            <Link to="/employee/ViewFeedback"style={linkStyle}>View Feedbacks</Link>
            <Link to="/employee/Setting"style={linkStyle}>Settings</Link>



            <LogoutButton />
            </nav>
     );
    };
    const linkStyle = {
     color: '#333',
     textDecoration: 'none',
     fontSize: '18px',
     padding: '10px 0',
     borderBottom: '1px solid #ddd'
    };
    export default EmployNavbar;