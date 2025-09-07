using {leave_request_app.db as model} from '../db/schema';

service ManagerService {
    entity Employee     as projection on model.Employee;
    entity Departments  as projection on model.Departments;
    entity Designations as projection on model.Designations;
    entity Status       as projection on model.Status;
    entity LeaveRequests as projection on model.LeaveRequests;
    entity Attendance as projection on model.Attendance;
}
