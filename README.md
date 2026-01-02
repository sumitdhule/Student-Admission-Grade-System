Student Admission and Grade Evaluation System

Project Description
This is a Spring MVC web application that allows users to submit student admission details and marks. The system calculates total marks, percentage, and grade dynamically and displays the result using JSP and JSTL. The project demonstrates form handling, request parameter binding, and MVC architecture in Spring.

Technologies Used
Java 21 (LTS)
Spring Boot (Spring MVC)
JSP and JSTL
Apache Tomcat (Embedded)
Maven
Git and GitHub

Features
Student admission form
Form data handling using @RequestParam
Automatic calculation of total marks and percentage
Grade evaluation (Excellent, Good, Average, Fail)
Dynamic result display using JSTL c:out and c:if
MVC-based project structure

Project Structure
src/main/java
com.student.controller - StudentController
com.student.model - Student
SpringMvcStudentAdmissionAndGradeEvaluateSystemApplication

src/main/webapp/WEB-INF/views
admission-form.jsp
admission-success.jsp

How to Run
1. Clone the repository from GitHub
2. Open the project in Eclipse, IntelliJ, or STS
3. Run the Spring Boot application
4. Open the browser and access:
   http://localhost:8080/admissionForm

Sample Output
Student Admission Result
Name: Shubham
Roll No: 4
Total Marks: 111
Percentage: 37%
Grade: Fail

Learning Outcomes
Understanding Spring MVC request handling
Form submission and data binding using @RequestParam
Using JSP Expression Language and JSTL
Implementing conditional logic in JSP
Working with MVC architecture
Using Git and GitHub for version control

Author
Sumit Dhule
Java | Spring MVC | Web Development
