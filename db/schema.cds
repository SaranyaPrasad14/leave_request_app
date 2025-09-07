using {
    cuid,
    managed
} from '@sap/cds/common';

namespace leave_request_app.db;

aspect CodeDesc {
    key code : String(3);
    name : String(50);
}

entity Employee : cuid, managed {
    firstName    : String(30);
    lastName     : String(30);
    email        : String(50);
    department   : Association to Departments;
    code         : String(3);
    designation  : Association to Designations
                       on designation.code = code;
    joiningDate  : Date;
    mobileNum    : Int16;
    address      : String(100);
    status       : Association to Status;
    familyMember : Composition of many FamilyMembers
                       on familyMember.employee = $self;

}

entity Departments : CodeDesc {}
entity Designations : CodeDesc {}
entity Status : CodeDesc {}

entity FamilyMembers:cuid {
    firstName    : String(30);
    lastName     : String(30);
    email        : String(50);
    mobile       : Int16;
    employee     : Association to Employee;
    address      : String(100);
    relationship : String(20);
}
entity LeaveRequests:cuid,managed{
    employee : Association to Employee;
    leaveType : Association to LeaveType;
    startDt : Date;
    endDt: Date;
    reason: String;
    status:Association to LeaveStatus;
}
entity LeaveType:CodeDesc{}
entity LeaveStatus:CodeDesc{}
entity AttendanceStatus:CodeDesc{}
entity Attendance:cuid,managed{
    employee:Association to Employee;
    date:Date;
    status:Association to AttendanceStatus;
    remark:String;
}