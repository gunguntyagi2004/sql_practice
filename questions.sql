use ducatTest;
# 1. Show all employees.
select * from Employees;
# 2. Show employee names and salaries only.
select emp_name,salary from Employees;
# 3. Find employees with salary > 65000.
select * from Employees where salary >65000;
# 4. Find employees from Delhi.
select * from Employees where city="Delhi";
# 5. Display unique cities from Employees.
select distinct(city) from Employees;
# 6. Show employees ordered by salary descending.
select * from Employees order by salary desc;
# 7. Show top 3 highest-paid employees.
select * from Employees order by salary desc limit 3;
# 8. Count total employees.
select count(*) from Employees;
# 9. Find maximum salary.
select max(salary) from Employees;
# 10. Find minimum salary.
select min(salary) from Employees;
# 11. Find average salary.
select avg(salary) from Employees;
# 12. Find total salary paid by company.
select sum(salary) from Employees;
# 13. Count employees department-wise.
select d.dept_name ,count(e.emp_id) from Employees as e
join Departments as d
on e.dept_id=d.dept_id
group by d.dept_name;

# 14. Show departments having more than 1 employee.
select d.dept_name ,count(e.emp_id)as count from Employees as e
join Departments as d
on e.dept_id=d.dept_id
group by d.dept_name
having count>1;

# 15. Find employees whose names start with 'A'.
select * from Employees where emp_name like 'A%';

# 16. Find employees whose names end with 'a'.
select * from Employees where emp_name like '%a';

# 17. Find employees joined after 2022.
select * from Employees where joining_date > '2022-12-31';

# 18 . Find employees with salary between 50000 and 70000
select * from Employees where salary  between 50000 and 70000;

# 19. Find employees working in Engineering department.
select d.dept_name,e.emp_name from Employees as e
join Departments as d
on e.dept_id=d.dept_id
where d.dept_name='Engineering';
# 20. Show employee name and department name.
select d.dept_name,e.emp_name from Employees as e
join Departments as d
on e.dept_id=d.dept_id;

# 21. Find total salary department-wise.
select d.dept_name,sum(salary) as total_sal from Employees as e
join Departments as d
on e.dept_id=d.dept_id
group by d.dept_name;

# 22. Find average salary department-wise
 select d.dept_name,avg(salary) as avg_sal from Employees as e
join Departments as d
on e.dept_id=d.dept_id
group by d.dept_name;

# 23. Find highest salary in each department.
select d.dept_name,max(salary) from Employees as e
join Departments as d
on e.dept_id=d.dept_id
group by d.dept_name;

# 24. Find lowest salary in each department.

select d.dept_name,min(salary) from Employees as e
join Departments as d
on e.dept_id=d.dept_id
group by d.dept_name;

# 25. Find employee count department-wise.
select d.dept_name,count(e.emp_id) from Employees as e
join Departments as d
on e.dept_id=d.dept_id
group by d.dept_name;

# 26. Show departments with average salary > 65000.
select d.dept_name,avg(salary) as avg_sal from Employees as e
join Departments as d
on e.dept_id=d.dept_id
group by d.dept_name
having avg_sal >65000;

# 27. Find customers who placed orders.
select c.customer_name,o.order_id from Customers as c
join Orders as o
on c.customer_id=o.customer_id;

# 28. Find customers who never placed orders.
select c.customer_name,o.order_id from Customers as c
left join Orders as o
on c.customer_id=o.customer_id
where o.order_id is null;

# 29. Find total orders by each customer.
select c.customer_name,count(o.order_id) as total_order from Customers as c
join Orders as o
on c.customer_id=o.customer_id
group by c.customer_name;

# 30. Find total spending by each customer.
select c.customer_name ,sum(o.total_amount) as total_spending from Customers as c
join Orders as o
on c.customer_id=o.customer_id
group by c.customer_name;

# 31. Find customer with highest spending.
select c.customer_name ,sum(o.total_amount) as total_spending from Customers as c
join Orders as o
on c.customer_id=o.customer_id
group by c.customer_name
order by total_spending desc
limit 1;

# 32.  Find most expensive product.
select product_name from Products order  by price desc limit 1; 

#33. Find least expensive product.
select product_name from Products order  by price asc limit 1;

# 34. Find total sales amount.
select sum(total_amount) from Orders;

# 35.Find sales by city.
select c.city , sum(o.total_amount) as total_sale from Customers as c
join Orders as o
on c.customer_id=o.customer_id
group by c.city;

# 36. Find products never ordered.
select p.product_name from Products as p
left join Order_Items as o
on p.product_id=o.product_id
where o.order_item_id is null;

# 37 .Find employees not assigned to any project.
select e.emp_name from Employees as e
left join Employee_Projects  as p
on e.emp_id=p.emp_id
where p.emp_id is null;

# 38. Find projects with no employees.
select p.project_id from Projects as ep
left join Employee_Projects  as p
on ep.project_id=p.project_id
where ep.project_id is null;

# 39. Show employee-project mapping.
select ep.emp_id ,p.project_name from Projects as p
join Employee_Projects as ep
on p.project_id=ep.project_id;

# 40. Find department managing maximum projects.
select d.dept_name , count(p.project_id) as count  from Departments as d
join Projects as p
on d.dept_id=p.dept_id
group by d.dept_name;

# 41.  Find employees earning more than department average.

select e.emp_id,e.emp_name from Employees as e where e.salary>(select avg(e2.salary) from Employees as e2 where e2.dept_id=e.dept_id);

# 42. Find second highest salary.
select max(salary) from Employees  where salary<(select max(salary) from  Employees);

# 43. Find third highest salary.
select max(salary) from Employees where salary <(select max(salary) from Employees where salary <(select max(salary) from Employees));

insert into Employees values(111,'Radha',5,107,62000,'2024-02-01','Hyderabad');

# 44. Find employees earning same salary as someone else.
select e1.emp_name,e2.emp_name,e1.salary from Employees as e1 
join Employees as e2
on e1.salary =e2.salary
where e1.emp_id<>e2.emp_id;

# 45. Find duplicate cities in employee table.
select city from Employees 
group by city 
having count(city)>1;

# 46. Find customer who placed maximum orders.
select c.customer_name ,count(o.order_id) as count from Customers as c
join Orders as o
on c.customer_id=o.customer_id
group by c.customer_name
order by count desc
limit 1;

# 47 Find department with highest average salary.
select dept_id ,avg(salary) as avg from Employees  group by dept_id order by avg desc limit 1;

# 48 Find employees and their managers.
select e1.emp_name as employee ,e2.emp_name  as manager from  Employees as e1
join Employees as e2
on e1.manager_id=e2.emp_id;

# 49. Find employees having manager assigned.
select e1.emp_name as employee from Employees as e1
left join Employees as e2
on e1.manager_id=e2.emp_id
where e2.emp_name is not  null;

 # 50 Find employees without manager.
select e1.emp_name as employee from Employees as e1
left join Employees as e2
on e1.manager_id=e2.emp_id
where e2.emp_name is   null;

# 51 Find nth highest salary.
delimiter $$
create function nth_salary(N int)
returns int
deterministic
begin  
    declare res_salary int;
    select  salary into res_salary from ( select salary ,dense_rank() over(order by salary desc ) as rnk from Employees)
    t
    where rnk=N
    limit 1;
    return res_salary;
end $$
delimiter ;    
    
select nth_salary(4);    

# 52. Find top 3 salaries from each department.
select dept_id , salary from(select dept_id, salary ,dense_rank() over(partition by dept_id order by salary desc)as rnk from Employees ) 
t 
where rnk in (1,2,3);

# 53. Find employees earning above company average.
select emp_name ,salary from Employees where salary >(select avg(salary) from Employees );

# 54.Find employees earning below company average.
select emp_name,salary from Employees  where salary <(select avg(salary) from Employees );

# 55. Find departments where average salary exceeds company average.
 select dept_id ,avg(salary) as avg from Employees group by dept_id having avg >(select avg(salary) from Employees);
 
# 56.  Find customers spending more than average customer spending.
select customer_id,sum(total_amount) as total_spending from Orders group by customer_id having total_spending >(select avg(total_amount) from Orders);

# 57. Find customers who bought Electronics.
select c.customer_name,p.product_name from Customers as c
join Orders as o
on c.customer_id=o.customer_id
join Order_Items as oi
on o.order_id=oi.order_id
join Products as p
on oi.product_id=p.product_id
where p.product_name ='Laptop'; 

# 58. Find customers who bought both Laptop and Mobile.
select c.customer_name,p.product_name from Customers as c
join Orders as o
on c.customer_id=o.customer_id
join Order_Items as oi
on o.order_id=oi.order_id
join Products as p
on oi.product_id=p.product_id
where p.product_name ='Laptop'and'Mobile'; 

# 59. Find customers who bought Laptop but not Mobile.
select c.customer_name,p.product_name from Customers as c
join Orders as o
on c.customer_id=o.customer_id
join Order_Items as oi
on o.order_id=oi.order_id
join Products as p
on oi.product_id=p.product_id
where p.product_name in ('Laptop','Mobile'); 

# 60.  Find products purchased by every customer.

select c.customer_name,count(p.product_name)as count from Customers as c
join Orders as o
on c.customer_id=o.customer_id
join Order_Items as oi
on o.order_id=oi.order_id
join Products as p
on oi.product_id=p.product_id
group by c.customer_name
having count=(select count(*) from Products);

# 61 Find most frequently purchased product.


select p.product_name,count(p.product_name)as count from Products as p
join Order_Items as oi
on p.product_id=oi.product_id
group by p.product_name
order by count desc 
limit 1;

# 62   Find monthly sales trend.
select month(c.signup_date),sum(o.total_amount) from Customers as c
join Orders as o
on c.customer_id=o.customer_id
group by c.customer_id;

# 63. Find running total of sales.
select order_id,total_amount,sum(total_amount)over(order by order_id) as running_total from Orders;

# 64. Find cumulative salary expense.
select emp_name,salary,sum(salary) over(order by emp_id) as cumm_salary from Employees;

# 65. Find employee salary rank company-wide.
 select emp_id ,emp_name,salary,rank()over(order by salary desc) as rnk from Employees;
 
 # 66 Find employee salary rank department-wise.
 select emp_id,emp_name,salary,dept_id ,dense_rank() over(partition by dept_id order by salary desc)as rnk from Employees;
 
 # 67. Find highest-paid employee from each department.
 select emp_id,emp_name,dept_id,salary from (
 select emp_id,emp_name,salary,dept_id ,dense_rank() over(partition by dept_id order by salary desc)as rnk from Employees) t 
 where rnk=1;
 
 # 68. Find lowest-paid employee from each department.
 select emp_id,emp_name,dept_id,salary from (
 select emp_id,emp_name,salary,dept_id ,dense_rank() over(partition by dept_id order by salary asc)as rnk from Employees) t 
 where rnk=1;
 
 # 69. Find employees working on same project.
select e1.emp_id,e2.emp_id,e1.project_id from Employee_Projects as e1 
join Employee_Projects as e2
on e1.project_id=e2.project_id and e1.emp_id < e2.emp_id;

# 70  Find departments having no projects.
select d.dept_name  from Departments as d
left join Projects as p
on d.dept_id=p.dept_id
where p.project_id is null;

# 71. Find projects whose budget exceeds department average.
select p.project_name,p.budget as avg  from Projects as p where p.budget >(select avg(p2.budget) from Projects as p2 where p.dept_id=p2.dept_id);

# 73. Find employee count under each manager.
select e2.emp_name as manager ,count(e1.emp_name) from Employees as e1
join Employees as e2
on e1.manager_id=e2.emp_id
group by e2.emp_name;

# 74. Find customers who ordered in consecutive months.
select c.customer_id,c.customer_name from Customers as c
join Orders as o
on c.customer_id=o.customer_id
join Orders as o2
on o.customer_id=o2.customer_id
where timestampdiff(
month,
DATE_FORMAT(o.order_date,'%Y-%m-01'),
        DATE_FORMAT(o2.order_date,'%Y-%m-01'))=1;
	

# 75. Find first order of every customer.
select customer_name,order_id,order_date from (
select c.customer_name,o.order_id,o.order_date,dense_rank() over (partition by c.customer_id order by o.order_date asc) as rnk from Customers as c
join Orders as o
on c.customer_id=o.customer_id) t  where rnk=1;

# 76. Find latest order of every customer.

select customer_name,order_id,order_date from (
select c.customer_name,o.order_id,o.order_date,dense_rank() over (partition by c.customer_id order by o.order_date desc) as rnk from Customers as c
join Orders as o
on c.customer_id=o.customer_id) t where rnk=1   ;

# 77. Find customers whose every order exceeds ₹10,000.
SELECT c.customer_id,
       c.customer_name
FROM Customers c
JOIN Orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING MIN(o.total_amount) > 10000;

# 78.   Find city contributing highest revenue.
select c.city,sum(o.total_amount) from Customers as c
join Orders as o
on c.customer_id=o.customer_id
group by c.city;

# 79. Find department contributing highest payroll.
select d.dept_name , sum(e.salary) from Employees as e
join Departments as d
on e.dept_id=d.dept_id
group by d.dept_name;


# 80. Find project with highest employee count.
select ep.project_id ,count(ep.emp_id) from Employee_Projects as ep
 join  Employees as e
on ep.emp_id=e.emp_id
group by ep.project_id;


# 81.Use ROW_NUMBER to identify top earners.
select emp_id,emp_name from (select emp_id,emp_name,row_number() over(order  by salary desc) as r from Employees )t
where r=1;




   
