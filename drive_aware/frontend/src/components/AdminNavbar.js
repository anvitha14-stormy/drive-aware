import React from 'react';
import { Link } from 'react-router-dom';
import LogoutButton from './LogoutButton';
import { Button } from '@mui/material';


const AdminNavbar = () => {
    return (
        <nav style={{ 
            display: 'flex', 
            flexDirection: 'column', 
            gap: '20px', 
            padding: '20px', 
            background: 'black', 
            height: '100vh', 
            width: '250px', 
            position: 'fixed',
            overflowY: 'auto' 
            }}>
        <Link to="/admin/AdminDash" style={linkStyle}>Dashboard</Link>
        <Link to="/admin/ManageUsers" style={linkStyle}>ManageUser</Link>
        <Link to="/admin/CustomersDetails"style={linkStyle}>Customers Details</Link>
        <Link to="/admin/ManageVehicle"style={linkStyle}>Manage Vehicle</Link>
        {/* <Link to="/Billing" style={linkStyle}>Billing</Link> */}
        
        <Link to="/admin/ManageFeedback"style={linkStyle}>ManageFeedback</Link>
        <Link to="/admin/Reports" style={linkStyle}>Reports</Link>
        {/* <Link to="/admin/RohanVehicle"style={linkStyle}>Vehicle</Link> */}
        <Link to="/admin/settings"style={linkStyle}>Settings</Link>
        <LogoutButton />
        </nav>
 );
};
const linkStyle = {
 color: 'white',
 textDecoration: 'none',
 fontSize: '18px',
 padding: '10px 0',
 borderBottom: '1px solid #ddd'
};
export default AdminNavbar;