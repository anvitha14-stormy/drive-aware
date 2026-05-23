import React, { useEffect, useState } from "react";
import{DataGrid}from '@mui/x-data-grid';
import { IconButton,Button,Dialog,DialogActions,DialogContent,DialogTitle,TextField,FormLabel } from "@mui/material";
import{Edit,Delete} from'@mui/icons-material';
import axios from'axios';
import AdminNavbar from "../../components/AdminNavbar";

const ManageFeedback=()=>{
    const[feedback,setFeedback]=useState([]);
    const[open,setOpen]=useState(false);
    const[formData,setFormData]=useState({name:"",email:"",feedback:"", joinDate:""});
    const[isEditing,setIsEditing]=useState(false);
    const[editFeedbackId,setEditFeedbackId]=useState(null);


   
    // const fetchFeedback = async () => {
    //     try {
    //         const response = await axios.get('http://localhost:5000/api/feedback');
    //         setFeedback(response.data);
    //         } catch (error) {
    //             console.error('Error fetching feedback:', error);
    //     }
    //     };
        
        useEffect(() => {
            fetchFeedback();
        }, []);

        const formatFeedbackDates = (feedbackData) => {
            return feedbackData.map(item => ({
            ...item,
            created_at: new Date(item.created_at).toLocaleDateString('en-GB') // Format as DD/MM/YYYY
            }));
        };

        const fetchFeedback = async () => {
            try {
            const response = await axios.get('http://localhost:5000/api/feedback');
            const formattedFeedback = formatFeedbackDates(response.data);
            setFeedback(formattedFeedback);
            } catch (error) {
            console.error('Error fetching feedback:', error);
            }
        };


        const handleOpen = () => {
            setIsEditing(false);
            setFormData({ name:"", email:"", feedback:"", joinDate:"" });
            setOpen(true);
            };

        const handleClose = () => {
            setOpen(false);
            };

            
        const handleChange = (e) => {
            const { name, value } = e.target;
            setFormData((prev) => ({ ...prev, [name]: value }));
            };


            const handleSubmit = async (e) => {
                e.preventDefault();
            
                try {
                    const feedbackData = {
                        name: formData.name,
                        email: formData.email,
                        feedback: formData.feedback,
                        created_on: isEditing ? formData.created_on : new Date().toISOString(), // ✅ Set date only when adding new feedback
                    };
            
                    if (isEditing) {
                        const response = await axios.put(`http://localhost:5000/api/updatefeedback/${editFeedbackId}`, feedbackData);
                        if (response.data.success) {
                            fetchFeedback();
                            handleClose();
                        }
                    } else {
                        await axios.post("http://localhost:5000/api/feedback", feedbackData);
                        fetchFeedback();
                        handleClose();
                    }
                } catch (error) {
                    console.error("Error saving feedback:", error);
                }
            };
            
            const handleEdit = (id) => {
                const feedbackItem = feedback.find((item) => item.feedback_id === id);
                if (!feedbackItem) return;
            
                setFormData({ 
                    name: feedbackItem.name, 
                    email: feedbackItem.email, 
                    feedback: feedbackItem.feedback, 
                    created_on: feedbackItem.created_on  
                });
            
                setEditFeedbackId(id);
                setIsEditing(true);
                setOpen(true);
            };
            
            


            const handleDelete = async (id) => {
                try {
                    await axios.delete(`http://localhost:5000/api/feedback/${id}`);
                    setFeedback((prev) => prev.filter(item => item.feedback_id !== id)); // ✅ Update UI instantly
                } catch (error) {
                    console.error("Error deleting feedback:", error);
                }
            };

            
            
            

    const columns = [
        { field: "id", headerName: "ID", width: 50 },
        { field: "name", headerName: "Name", width: 200 },
        { field: "email", headerName: "Email", width: 250 },
        { field: "feedback", headerName: "Feedback", width: 300 },
        { field: "created_at",headerName: "Created On",width:120},
    ];


                    return (
                        <div style={{ display: 'flex' }}>
                            <AdminNavbar />
                            <div style={{ marginLeft: '270px', padding: '20px', width: '100%' }}>
                                <h2>View Feedback</h2>
                    
                            
                    
                                <div style={{ height: 600, width: '90%' }}>
                                <DataGrid 
                                    rows={feedback} 
                                    columns={columns} 
                                    pageSize={5} 
                                    checkboxSelection 
                                    getRowId={(row) => row.id}
                                />

                                </div>
                    
                                {/* Add/Edit User Dialog */}
                                <Dialog open={open} onClose={handleClose}>
                                    <DialogTitle>{isEditing ? 'Edit Feedback' : 'Add Feedback'}</DialogTitle>
                                    <DialogContent>
                                        <form onSubmit={handleSubmit}>
                                            <TextField
                                                margin="dense"
                                                label="Name"
                                                name="name"
                                                value={formData.name}
                                                onChange={handleChange}
                                                fullWidth
                                                required
                                            />
                    
                                            <TextField
                                                margin="dense"
                                                label="Email"
                                                name="email"
                                                type="email"
                                                value={formData.email}
                                                onChange={handleChange}
                                                fullWidth
                                                required
                                            />
                    
                                            <TextField
                                                variant="outlined"
                                                label="Write Feedback"
                                                name="feedback"
                                                multiline
                                                rows={3}
                                                fullWidth
                                                value={formData.feedback}
                                                onChange={handleChange}
                                            />
                    
                                            {/* Buttons inside the form to ensure submission works */}
                                            <DialogActions>
                                                <Button onClick={handleClose} color="secondary">Cancel</Button>
                                                <Button type="submit" color="primary">
                                                    {isEditing ? 'Update' : 'Add'}
                                                </Button>
                                            </DialogActions>
                                        </form>
                                    </DialogContent>
                                </Dialog>
                            </div>
                        </div>
                    );
                    
};
export default ManageFeedback;