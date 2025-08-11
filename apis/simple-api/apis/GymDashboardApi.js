// GymDashboardApi.js
import { error } from 'console';
import fs from "fs";
import path from 'path';

class GymDashboardApi {

    constructor(mainApp) {
        this.app = mainApp;
        this.setupEndpoints();
    }

    setupEndpoints() {
        this.setGetDashboard();
    }

    readData() {
        try {
            const data = fs.readFileSync("./jsonsData/DashboardInfo.json");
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
}

export default GymDashboardApi;