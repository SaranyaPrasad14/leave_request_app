using {leave_request_app.db as model} from '../db/schema';

service EmployeeService {
    entity Employee     as projection on model.Employee;
    entity Departments  as projection on model.Departments;
    entity Designations as projection on model.Designations;
    entity Status       as projection on model.Status;
    entity FamilyMembers as projection on model.FamilyMembers;
    entity Attendance as projection on model.Attendance;
    entity AttendanceStatus as projection on model.AttendanceStatus;
}
