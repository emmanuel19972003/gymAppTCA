// WorkoutInfoAPI.js
import { error } from 'console';
import fs from "fs";
import path from 'path';

class WorkoutInfoAPI {

    constructor(mainApp) {
        this.app = mainApp;
        this.setupEndpoints();
    }

    setupEndpoints() {
        this.setGetWorkoutByID();
    }

    readData() {
        try {
            const data = fs.readFileSync("./jsonsData/WorkoutInfo.json");
            return JSON.parse(data);
        } catch {
            console.log(error);
            return { libros: [] };
        }
    }

    setGetDashboard() {
        this.app.get("/DashboardInfo", (req, res) => {
            const data = this.readData();
            res.json(data);
        })
    }

    setGetWorkoutByID() {
        this.app.get("/workouts/id/:id", (req, res) => {
            const data = this.readData();
            const id = req.params.id;
            const workout = data.workoutInfo.find((workout) => workout.id === id);
            if (!workout) {
                return res.status(404).json({ error: "Book not found" });
            }
            res.json(workout)
        })
    }
}

export default WorkoutInfoAPI;