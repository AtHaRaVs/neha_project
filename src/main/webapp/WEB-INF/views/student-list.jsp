<%@ page import="java.util.List" %>
<%@ page import="com.example.studentcrud.model.Student" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Student List</title>
    <link rel="stylesheet" href="/css/style.css">
</head>
<body>
<div class="container">
    <h1>Student Management</h1>

    <div class="top-bar">
        <a class="btn" href="/students/new">Add New Student</a>
    </div>

    <table>
        <tr>
            <th>ID</th>
            <th>Name</th>
            <th>Email</th>
            <th>Course</th>
            <th>Actions</th>
        </tr>
        <%
            List<Student> students = (List<Student>) request.getAttribute("students");
            if (students != null && !students.isEmpty()) {
                for (Student student : students) {
        %>
        <tr>
            <td><%= student.getId() %></td>
            <td><%= student.getName() %></td>
            <td><%= student.getEmail() %></td>
            <td><%= student.getCourse() %></td>
            <td>
                <a class="link" href="/students/edit?id=<%= student.getId() %>">Edit</a>
                <a class="link danger"
                   href="/students/delete?id=<%= student.getId() %>"
                   onclick="return confirm('Are you sure you want to delete this student?')">Delete</a>
            </td>
        </tr>
        <%
                }
            } else {
        %>
        <tr>
            <td colspan="5">No students found.</td>
        </tr>
        <%
            }
        %>
    </table>
</div>
</body>
</html>
