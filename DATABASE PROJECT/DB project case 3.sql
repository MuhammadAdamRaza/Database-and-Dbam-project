use software_house;

select * from project where start_date = '30-12-2021' and last_date = '30-02-2022';
select dept_name from department where no_of_emp = 20 or no_of_emp = 80;
select * from employee where not emp_first_name = 'Ali';
select * from manager where mgr_ssd in(1, 2, 5, 10);
select * from customer where price not in(25000, 35000, 45000);
select * from employee where emp_salary between 25000 and 90000;
select * from manager where mgr_first_name like 'A%';


select employee.emp_first_name, manager.mgr_first_name from employee inner JOIN manager on employee.emp_first_name = manager.mgr_first_name ;
select project.p_no, project.p_name, department.dept_no, department.dept_name from project inner JOIN department on project.p_no = department.dept_no ;
select employee.emp_last_name, manager.mgr_last_name from employee right JOIN manager on employee.emp_last_name = manager.mgr_last_name ;
select employee.emp_first_name, customer.first_name from employee right JOIN customer on employee.emp_first_name = customer.first_name ;
select customer.first_name, manager.mgr_first_name from customer left JOIN manager on customer.first_name = manager.mgr_first_name ;
select employee.emp_last_name, manager.mgr_last_name from employee left JOIN manager on employee.emp_last_name = manager.mgr_last_name ;
select project.p_name, department.dept_name from project, department where project.p_no = department.dept_no and project.p_no = 5;



select distinct emp_first_name from employee;
select distinct mgr_first_name from manager;
select distinct concat(first_name, " " , last_name) from customer;
select distinct concat(first_name, " " , last_name) from customer group by last_name;
select distinct concat(first_name, " " , last_name), price from customer group by last_name having price > 30000;
select * from manager order by mgr_first_name;
select * from department order by dept_name;


select * from employee where emp_salary = (select mgr_salary from manager where mgr_ssd=1);
select * from manager where mgr_salary > (select price from customer where order_no = 10);
select * from manager where mgr_salary < (select emp_salary from employee where emp_ssd = 1);
select * from employee where dob = (select dob from manager where mgr_ssd = 1);



create view fname as select emp_first_name, emp_salary from employee where emp_first_name = 'Ali';
create view fnamemgr as select concat(mgr_first_name, " " , mgr_last_name) from manager;
create view dept as select dept_name, no_of_emp from department;
create view emp_date as select concat(emp_first_name, " " , emp_last_name), dob from employee;
create view mgr_date as select concat(mgr_first_name, " " , mgr_last_name), dob from manager;
