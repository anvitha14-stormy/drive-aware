import React, { useEffect, useState } from "react";
import { DataGrid } from "@mui/x-data-grid";
import axios from "axios";
import EmployNavbar from "../../components/EmployNavbar";

const ViewFeedback = () => {
    const [feedback, setFeedback] = useState([]);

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

    const columns = [
        { field: "id", headerName: "ID", width: 50 },
        { field: "name", headerName: "Name", width: 200 },
        { field: "email", headerName: "Email", width: 250 },
        { field: "feedback", headerName: "Feedbacks", width: 300 },
        { field: "created_at", headerName: "Created On", width: 200 },
    ];

    return (
        <div style={{ display: "flex" }}>
            <EmployNavbar />
            <div style={{ marginLeft: "270px", padding: "20px", width: "100%" }}>
                <h2>View Feedbacks</h2>
                <div style={{ height: 400, width: "100%" }}>
                    <DataGrid
                        rows={feedback}
                        columns={columns}
                        pageSize={5}
                        getRowId={(row) => row.id}
                    />
                </div>
            </div>
        </div>
    );
};

export default ViewFeedback;
