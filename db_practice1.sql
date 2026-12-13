
CREATE TABLE department(dep_no int not null primary key,dep_name varchar(15) not null,loc varchar(15) not null,mgr int not null,exp_bdg int not null,rev_bdg int not null);

 Name					   Null?    			Type
 ---------------------------		 --------	 		---------------------
 DEP_NO 				   NOT NULL 		NUMBER(38)
 DEP_NAME			   NOT NULL 		VARCHAR2(15)
 LOC					   NOT NULL 		VARCHAR2(15)
 MGR					   NOT NULL 		NUMBER(38)
 EXP_BDG				   NOT NULL 		NUMBER(38)
 REV_BDG				   NOT NULL 		NUMBER(38)


SQL> select * from department;

DEP_NO  DEP_NAME	   LOC		  MGR	         EXP_BDG    REV_BDG
----------   --------------- 	---------------   ----------      ----------      ----------
60            Shipping	           Trivandrum	 215	          90000	     	0
10            Accounting	 Cochin	 200	          100000	0
30            Research	            Cochin	 105	          125000	0
40            Sales	           Trichur	 109	          280000       8000
50            Manufacturing    Kottayam	 210	          130000	0


 CREATE TABLE dependent(pid int not null primary key,fname varchar(15) not null,lname varchar(15) not null,place varchar(15) not null,empno int not null);
 
 Name				Null?    		Type
 -----------------		 ---------		-------------------
 PID				NOT NULL 		NUMBER(38)
 FNAME			NOT NULL 		VARCHAR2(15)
 LNAME			NOT NULL 		VARCHAR2(15)
 PLACE			NOT NULL 		VARCHAR2(15)
 EMPNO			NOT NULL 		NUMBER(38)






SQL> select * from dependent;

 PID 		FNAME	   LNAME	   PLACE		EMPNO
------		------------- 	  -----------        ---------------         ----------
1010 		Anu		   Jose 	   	  Trivandrum		  214
1020 		Neenu	   	   Thomas	   Kollam		  200
1022		Anamika	   Thampi	   Kollam		  200
1031 		Swetha	   Das		   Kottayam		  109


CREATE TABLE employee(empno int not null primary key,name varchar(10) not null,job varchar(10) not null,salary int not null,comm varchar(10),depno int not null,foreign key(depno) references department(dep_no),sex varchar(2));

Name				Null?    		Type
 ------------------		-------- 		----------------------------
 EMPNO			NOT NULL 		NUMBER(38)
 NAME			NOT NULL 		VARCHAR2(10)
 JOB				NOT NULL 		VARCHAR2(10)
 SALARY 			NOT NULL 		NUMBER(38)
 COMM						VARCHAR2(10)
 DEPNO			NOT NULL 		NUMBER(38)
 SEX						    	VARCHAR2(2)


SQL> select * from employee;

EMPNO    NAME         JOB	             SALARY        COMM        DEPNO		 SEX
----------   ----------      ----------       ----------       ----------       --------- 	--------
100    	     Wilson        CLRK	  17000		           10 		M
101          Smitha        SLSM	  25000          1300	           40 		F
103          Roy	   ANLST	  35000		           30		M
105          Watson       MNGR	  45000          0	   	30 		M
109          Alan           MNGR	  30000          8000	           40 		M
110          Tina            CLRK	  18000		           50 		F
200          Karthika     MNGR	  29000		           10 		F
210          Rita            MNGR	  36500		           50		F
213          Manacy      CLRK	  16250		           10 		F
214          Simpson     DRVR	  3250				60 		M
215          Deepa         ANLST	  27000		           60 		F
220          Soosan       SLSM	  28500 	5300	           60		F






1. Return details of all managers from employee table sorted alphabetically by name.
SQL> SELECT * FROM Employee WHERE Job='Mngr' ORDER BY Name;

EMPNO 	NAME 	   JOB		SALARY   COMM   SEX              DEPTNO
---------- 	--------------- --------------- ----------      ----------   ----------         ----------
109     	Alan 	   	 Mngr 		30000	       8000        M		 40
200     	Karthika	 Mngr 		25000		            F		 10
210    		Rita 	   	 Mngr 		36500		            F		 50
105    		Watson	 Mngr 		45000	        0             M		 30

2. Return details of all employees in department 40 ordered by EMPNO.
SQL> SELECT * FROM Employee WHERE DeptNo=40 ORDER BY EmpNo;

EMPNO  NAME 	   JOB		 SALARY	COMM 	SEX		DEPTNO
----------  -----------     -----------     ----------       ---------- -	-------------- ----------
101        Smitha	   Slsm 	25000	           1300 		F		 40
109        Alan 	   Mngr 	30000	           8000 		M		 40


3. Return information about all female employee ordered by NAME.
SQL> SELECT * FROM Employee WHERE Sex='F' ORDER BY Name;

 EMPNO   NAME 	   JOB	      SALARY    COMM       SEX	  	DEPTNO
----------    ----------    ---------    ----------       ---------- -  -------------- ----------
  215          Deepa	   Anlst	2700	                          F		 60
  200          Karthika	   Mngr 	25000		               F		 10
  213          Menacy	   Clerk 	16250		               F		 10
  210          Rita 	   Mngr 	36500		               F		 50
  101          Smitha	   Slsm 	25000	    1300              F		 40
  220          Soosan	   Slsm 	28500	    5300              F		 60
  110          Tina 	   Clerk	18000		               F		 50

7 rows selected.


Q4, Find minimum, maximum and average salary of Employees in each department
SQL> SELECT MIN(Salary), MAX(Salary), AVG(Salary),DeptNo FROM Employee GROUP BY DeptNo;

MIN(SALARY)      MAX(SALARY)     AVG(SALARY)	DEPTNO
-----------                   -----------                -----------                     ----------
      35000	          45000                          40000	                    30
      25000	          30000                          27500	                    40
      18000	          36500                          27250	                    50
 




     16250	           25000                     19416.6667	                 10
     2700	           28500                     13150	                            60

5. Find Minimum, Maximum and commission paid and count of employees who were paid with commission.
SQL> SELECT MIN(Comm), MAX(Comm), AVG(Comm) FROM Employee;       

 MIN(COMM)     MAX(COMM)    AVG(COMM)   TOTAL     COUNT(Comm)
----------                ----------               ---------               -  ----           ----------
	 0	         8000	                3650               14600	       4

6. Number of employees listed in each job.
SQL> SELECT COUNT(*), Job FROM Employee GROUP BY Job;

  COUNT(*) 		JOB
----------		 ---------------
	 3    		Clerk
	 2    		Anlst
	 2   		Slsm
	 1   		Drvr
	 4 		Mngr

7. Total salary paid to each job in the category.
SQL> SELECT SUM(Salary), Job FROM Employee GROUP BY Job;

SUM(SALARY) 		JOB
----------- 			---------------
      51250       		Clerk
      37700       		Anlst
      53500       		Slsm
      8250        		Drvr
      136500      		Mngr


8. Return all DEPT_ÑOs in employee table(Ensure that each DEPT_ÑO appears only once).
SQL> SELECT UNIQUE DeptNo FROM Employee;

    DEPTNO
----------
	30
	40
	50
	10
	60



9. Return EMPNO,NAME and SALARY of females in department 10.
SQL> SELECT EmpNo, Name, Salary FROM Employee WHERE DeptNo=10 AND Sex='F';

     EMPNO 		NAME 	       	SALARY
----------		 ---------------		 ----------
       200     		Karthika		25000
       213     		Menacy		16250

10.Return EMPNO, NAME and SALARY of all male managers ordered by NAME.v
SQL> SELECT EmpNo, Name, Salary FROM Employee WHERE Job='Mngr' AND Sex='M';

     EMPNO 		NAME 	     	  SALARY
----------		 --------------- 	----------
       105 		Watson		45000
       109 		Alan 			30000

11.Return NAME and JOB of all female sales man and managers.
SQL> SELECT  Name,Job FROM Employee WHERE Sex='F' AND Job='Mngr' OR Job='Slsm' ;

NAME			JOB
--------------- 			---------------
Smitha			Slsm
Karthika	         		Mngr
Rita		          		Mngr
Soosan			Slsm

12.Display EMPNO and NAME of employees in employee table who are a either manager or
a clerk in department 50.
SQL> SELECT  EmpNo,Name FROM Employee WHERE DeptNo=50 AND Job IN ('Mngr','Clerk') ;

      EMPNO		 NAME
---------- 		---------------
       110        		Tina
       210        		Rita









13.List the name of employee who are neither a clerk nor a salesman.
SQL> SELECT  Name FROM Employee WHERE Job NOT LIKE 'Clerk' AND Job NOT LIKE 'Slsm' ;

NAME
---------------
Roy
Watson
Alan
Karthika
Rita
Simpson
Deepa

7 rows selected.

14.Return details of all clerks working in departments other than department 10.
SQL> SELECT * FROM Employee WHERE DeptNo NOT IN 10;

 EMPNO    NAME 	     JOB      SALARY    COMM 	SEX	       DEPTNO
----------      ---------     -------      ----------     ---------- 	--------        ----------
       101      Smitha	     Slsm 	25000	      1300     	 F		 40
       103      Roy	     Anlst	35000		      	 M		 30
       105      Watson	     Mngr 	45000	       0        	 M		 30
       109      Alan 	     Mngr 	30000	       8000      	 M		 40
       110      Tina 	     Clerk	18000		      	 F		 50
       210      Rita 	     Mngr 	36500		      	 F		 50
       214      Simpson    Drvr          8250		      	 M		 60
       215      Deepa	     Anlst	2700		      	 F		 60
       220      Soosan	     Slsm 	28500	       5300        F		 60

9 rows selected.

15. Find names of employees containing letters U and E.
SQL> SELECT Name FROM Employee WHERE Name LIKE '%u%' AND Name LIKE '%e%';

no row selected

16.List all employee who earned commission.
SQL> SELECT * FROM Employee WHERE Comm>0;

    





EMPNO    NAME      JOB	        SALARY        COMM        SEX	  DEPTNO
----------    -----------    --------     ---------- -	---------     ----------	  ---------
       101     Smitha	   Slsm 	25000	    	1300 		F	   40
       109     Alan 	   Mngr 	30000	    	8000 		M	   40
       220     Soosan	   Slsm 	28500	    	5300		F	   60

17. Find EMPNO ,NAME and JOB of all females who are not managers.
SQL> SELECT EmpNo, Name, Job FROM Employee WHERE Job NOT LIKE 'Mngr' AND Sex='F';

     EMPNO		 NAME 	   	JOB
---------- 		--------------- -	--------------
       101 		Smitha	   	Slsm
       110   		Tina 	   		Clerk
       213 		Menacy	   	Clerk
       215 		Deepa	   		Anlst
       220 		Soosan	   	Slsm

SQL> commit;

18.Find EMPNO,NAME and SALARY of all employees who earn more than 10000 but less
than 40000.
SQL> SELECT DeptNo, Name, Salary FROM Employee WHERE Salary>10000 AND Salary<40000;

DEPTNO 		NAME 	          SALARY
---------- -		--------------  		----------
	10   		Wilson		17000
	40 		Smitha		25000
	30		 Roy			35000
	40 		Alan 			30000
	50 		Tina 			18000
	10 		Karthika		25000
	50 		Rita 			36500
	10 		Menacy		16250
	60 		Soosan		28500

9 rows selected.

19.Use lN operator to find NAME and EMPNO of EMPLOYEE who are analyst or manager
ordered by NAME.





SQL> SELECT Name,EmpNo FROM Employee WHERE Job IN ('Mngr','Anlst') ORDER BY Name;

NAME		     	EMPNO
--------------- 			----------
Alan		       		109
Deepa		       		215
Karthika	       		200
Rita		       		210
Roy		       		103
Watson	       		105

6 rows selected.

20.Find the employee number, name and salary who been paid commission and whose salary
is greater than 30000 .
SQL> SELECT Name,EmpNo,Salary FROM Employee WHERE Salary>=30000 AND Comm>0;

NAME            	EMPNO   	  SALARY
--------------- 		---------- 	----------
Alan		       	109		30000

21.Find DEP-NO ,DEP-NAME, SALARY, JOB, SEX ordered by EMPNO within
department
SQL> SELECT d.DeptName,e.* FROM Employee e INNER JOIN Department d ON e.DeptNo=d.DeptNo ORDER BY e.EmpNo;

DEPTNAME	   EMPNO    NAME           JOB	  SALARY    COMM    SEX   DEPTNO
---------------    ----------    --------------- --------------- ---------- ---------- ---------------
Accounting	      100       Wilson	      Clerk           17000                        M	      10
Sales		      101       Smitha	      Slsm            25000        1300        F         40
Research	      103       Roy             Anlst            35000                       M	      30
Research	      105       Watson	     Mngr            45000	  0            M  	      30
Sales		      109      Alan 	     Mngr            30000        8000        M	      40         
Manufacturing    110      Tina 	     Clerk            18000	                 F	      50
Accounting	      200      Karthika      Mngr            25000		      F	      10
Manufacturing    210      Rita 	     Mngr            36500	        	      F	      50
Accounting	      213      Menacy	     Clerk            16250		      F	      10
Shipping	      214      Simpson	     Drvr             8250		     M	      60
Shipping	      215      Deepa	     Anlst            2700		      F	      60
Shipping	      220      Soosan	     Slsm 	    28500	5300         F	      60

12 rows selected.


22.Display the name of employee and dependant name if dependant is staying in the same
location where employee is working .
SQL> 22,SELECT dd.FName,dd.LName,e.Name, dd.Place FROM Employee e JOIN Department d ON e.DeptNo=d.DeptNo JOIN Dependent dd ON dd.EmpNo=e.EmpNo  WHERE dd.Place=d.Loc ;

FNAME		LNAME		NAME		PLACE
--------------- --------------- --------------- ---------------
Anu		           Jose		         Simpson 	        Trivandrum
 

23.Find company location of employee named Watson.
SQL> SELECT e.name, d.Loc FROM Employee e INNER JOIN Department d ON e.DeptNo=d.DeptNo WHERE e.Name='Watson';

NAME		LOC
--------------- ---------------
Watson	       Cochin

24.Find name, EMPNO,DEP-NAME for all employee who work in ‘Trichur’ and order by
EMPNO in descending order
SQL> SELECT e.name,e.EmpNo,d.DeptName FROM Employee e INNER JOIN Department d ON e.DeptNo=d.DeptNo WHERE d.Loc='Trissur' ORDER BY e.EmpNo DESC;

NAME           EMPNO		 DEPTNAME
--------------- -----------		--------------
Alan		       109 		Sales
Smitha	       101 		Sales


25.Retrieve NAME and SALARY of all employee who earned more than average salary.
SQL> SELECT Name,Salary FROM Employee WHERE Salary > (SELECT AVG(Salary) FROM Employee) ;

NAME		    SALARY
--------------- 		     ----------
Smitha		     25000
Roy		                35000
Watson	                45000
Alan		                30000






Karthika	                25000
Rita		                36500
Soosan		     28500

7 rows selected.

26.Find NAME, JOB, DEP NAME, LOCATION of all female employee order by
EMPNAME.
SQL> SELECT e.Name, e.Job,d.DeptName,d.Loc FROM Employee e INNER JOIN Department d ON e.DeptNo=d.DeptNo WHERE e.Sex='F' ORDER BY e.EmpNo;

NAME		JOB		DEPTNAME		LOC
--------------- --------------- --------------- -------		--------
Smitha		Slsm		Sales			Trissur
Tina		           Clerk		Manufacturing 	 Kottayam
Karthika	           Mngr		Accounting		Cochin
Rita		           Mngr		Manufacturing 	Kottayam
Menacy	           Clerk	           Accounting		Cochin
Deepa		           Anlst		Shipping		Trivandrum
Soosan	           Slsm		Shipping		Trivandrum

7 rows selected.

27.Find the EMPNAME,DEP,NAME of all manager order by department name.
SQL> SELECT e.Name,d.Deptname FROM Employee e INNER JOIN Department d ON e.DeptNo=d.DeptNo WHERE Job='Mngr' ORDER BY d.Deptname;

NAME		DEPTNAME
--------------- 		---------------
Karthika		Accounting
Rita			Manufacturing
Watson		Research
Alan			Sales

28.Find NAME and DEP-NAME of employee who earns highest salary.
SQL> SELECT e.Name,d.Deptname,e.Salary FROM Employee e INNER JOIN Department d ON e.DeptNo=d.DeptNo WHERE e.Salary = (SELECT MAX(Salary) FROM Employee);










NAME		DEPTNAME	   	 SALARY
--------------- 		--------------- 		----------
Watson		Research	   	  45000

29.Find name, department name, commission of all employee who paid commission order by
name.
SQL> SELECT e.Name,d.Deptname,e.Comm FROM Employee e INNER JOIN Department d ON e.DeptNo=d.DeptNo WHERE e.Comm>0 ORDER BY e.Name;

NAME		DEPTNAME	      	COMM
--------------- 		--------------- 		----------
Alan		        	 Sales		      	  8000
Smitha		Sales		      	1300
Soosan		Shipping	      	5300

30. Display employee name and department name of all employees working in departments
that has at least three employees. Order the output in alphabetical order first by department
name and then by employee name.
SQL> SELECT e.Name,d.Deptname FROM Employee e INNER JOIN Department d ON e.DeptNo=d.DeptNo WHERE d.DeptNo IN (SELECT DeptNo FROM Employee GROUP BY DeptNo HAVING COUNT(*)>2) ORDER BY d.Deptname , e.Name;

NAME	DEPTNAME
--------------- ---------------
Karthika	Accounting
Menacy	Accounting
Wilson	Accounting
Deepa		Shipping
Simpson 	Shipping
Soosan	Shipping

6 rows selected.

q31 Find name, department name and commission of all employees who NOT paid
commission order by name.
SQL> SELECT e.Name,d.Deptname,e.Comm FROM Employee e INNER JOIN Department d ON e.DeptNo=d.DeptNo WHERE e.Comm IS null OR e.Comm=0 ORDER BY e.Name;






NAME	DEPTNAME	     	 COMM
--------------- ---------------		 ----------
Deepa		Shipping
Karthika	Accounting
Menacy	Accounting
Rita		Manufacturing
Roy		Research
Simpson 	Shipping
Tina		Manufacturing
Watson	Research		      0
Wilson	Accounting

9 rows selected.

q32.List name and salary of all employee in department number l0 and 30.
SQL> SELECT Name,Salary,DeptNo FROM Employee WHERE DeptNo IN (10,30);

NAME		SALARY     DEPTNO
--------------- 		---------- 	----------
Wilson             	17000	   	10
Roy		    	 35000	 30
Watson	    	45000	   	30
Karthika	     	25000	   	10
Menacy	  	16250	   	10

33.List jobs of employees in department 30 which are not done in department 40.
SQL> SELECT Name,Job,DeptNo FROM Employee WHERE DeptNo NOT IN (40);

NAME	JOB		    DEPTNO
--------------- --------------- ----------
Wilson	Clerk			10
Roy		Anlst			30
Watson	Mngr			30
Tina		Clerk			50
Karthika	Mngr			10
Rita		Mngr			50
Menacy	Clerk			10
Simpson 	Drvr			60
Deepa		Anlst			60
Soosan	Slsm			60

10 rows selected.



34.List out job and salary of employees in department l0 and 40 who draw the same salary
SQL> SELECT e.Name, e.Job,e.Salary FROM Employee e WHERE DeptNo IN (10,40) AND Salary IN (SELECT e2.Salary FROM Employee e2 WHERE e2.EmpNo != e.EmpNo);

NAME	JOB		    SALARY
--------------- --------------- ----------
Karthika	Mngr		     25000
Smitha	Slsm		     25000

35.Create a view to display EMPNO' NAME ' JOB of employee from employee table who
works as manager.
SQL> CREATE VIEW Manager AS SELECT EmpNo, Name, Job FROM Employee WHERE Job='Mngr';

View created.

SQL> SELECT * FROM Manager;

     EMPNO 		NAME 	   	JOB
---------- 		--------------- 	---------------
       105  		Watson	   	Mngr
       109   		Alan 	   		Mngr
       200  		Karthika	   	Mngr
       210   		Rita 	   		Mngr

36.Select EMPNO, NAME,JOB and SALARY of employee who works as clerk and having
salary greater than 1650.
SQL> SELECT EmpNo,Name, Job, Salary FROM Employee WHERE Job='Clerk' AND Salary > 1650;

     EMPNO 	NAME      		JOB		       SALARY
---------- ---------------		 --------------- 	----------
       100   	Wilson	   	Clerk			17000
       110  	Tina 	    		Clerk			18000
       213 	Menacy	   	Clerk			16250

37.Create an index for column FNAME and LNAME in Dependant table.
SQL> CREATE INDEX Dep ON Dependent(FName,LName);

Index created.



38.Delete person with ID=1031 in Dependant table.
SQL> SELECT * FROM Dependent;

       PID	 FNAME	   LNAME	   PLACE		EMPNO
---------- 	--------------- --------------- --------------- 	----------
      1010 	Anu		   Jose 	             Trivandrum		  214
      1020 	Neenu	   	   Thomas	   Kollam		  200
      1022 	Anamika	   Thampi	   Kollam		  200
      1031 	Swetha	   Das		   Kottayam		  109


39.Return EMPNO,NAME and SALARY of any one of the females in department 10.
SQL> SELECT EmpNo,Name,Salary FROM Employee WHERE Sex='F' AND DeptNo=10 AND ROWNUM=1;

 EMPNO 	NAME 	       	SALARY
---------- 	--------------- 		----------
       200 	Karthika		25000


40.Delete the employee Karthika with all her dependantss
SQL> SELECT EmpNo,Name,Salary FROM Employee WHERE Sex='F' AND DeptNo=10 AND ROWNUM=1;

     EMPNO      NAME 	       SALARY
----------       ---------------        ----------
       200            Karthika		 25000

SQL> DELETE FROM Dependent WHERE EmpNo IN (SELECT EmpNo FROM Employee WHERE Name='Karthika');

2 rows deleted.

















