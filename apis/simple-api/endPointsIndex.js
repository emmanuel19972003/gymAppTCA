//endPointsIndex
import BooksApi from './apis/BooksApi.js';
import GymDashboardApi from './apis/GymDashboardApi.js';
import WorkoutInfoAPI from './apis/WorkoutInfoAPI.js';


class EndPointsIndex {

    constructor(app) {
        this.app = app;
        this.endpoints = [];
        this.simpleEndpoints();
    }

    simpleEndpoints() {
        const bookSetUp = new BooksApi(this.app);  
        const gymDashboardSetUp = new GymDashboardApi(this.app);
        const workoutInfoSetUp = new WorkoutInfoAPI(this.app);
    }

    addEndpoint(method, path, handler) {
        this.endpoints.push({ method, path, handler });
        this.app[method](path, handler);
    }

    setupEndpoints() {
        this.endpoints.forEach(endpoint => {
            this.app[endpoint.method](endpoint.path, endpoint.handler);
        });
    }
}

export default EndPointsIndex;