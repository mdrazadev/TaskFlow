import express from "express";
import cors from "cors";

const app = express();

app.use(express.json());
app.use(cors());

// GET: HEALTH CHECK
app.get("/api/health-check", (req, res) => {
    res.status(200).send({
        message: "Server is listing at 3000",
        statusCode: 200
    })
});

// GET: DASHBOARD DATA
app.get("/api/dashboard", (req, res) => {
    res.status(200).send({
        "message": "Fetched dashboard data",
        "statusCode": 200,
        "data": {
            "totalCount": 20,
            "completedCount": 12,
            "pendingCount": 8,
            "notificationCount": 0,
            "pendingList": [],
            "completedList": []
        }
    });
});

// POST: ADD TASK
app.post("/api/task/add", (req, res) => {
    res.status(201).send({
        "message": "Task added successfully.",
        "statusCode": 201,
    })
});

// DELETE: DELETE TASK BY ID
app.delete("/api/task/delete/:id", (req, res) => {
    const id = req.params.id;

    res.status(204).send({
        "message": "Task deleted successfully",
        "statusCode": 204,

    });
});

// GET: GET TASK BY ID
app.get("/api/task/:id", (req, res) => {
    const id = req.params.id;
    res.status(200).send({
        "message": "Task fetched successfully",
        "statusCode": 200,
        "data": {
            "id": id,
            "title": "This is a title",
            "description": "This is a dummy data.",
            "dueDate": "01-01-2025",
            "createdAt": "-1-01-2025"
        }
    });
});

// GET: GET LIST OF TASKS
app.get("/api/tasks", (req, res) => {
    res.status(200).send({
        "message": "Task list fetched successfully",
        "statusCode": 200,
        "data": [],
    });
});

// DELETE: DELETE MULTIPLE TASKS SAME TIME
app.delete("/api/tasks/delete", (req, res) => {
    const ids = req.body;
    res.status(204).send();
});

app.listen(3000);