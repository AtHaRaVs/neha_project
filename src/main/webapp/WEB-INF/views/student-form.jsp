<%@ page import="com.example.studentcrud.model.Student" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Student Form</title>
    <link rel="stylesheet" href="/css/style.css">
</head>
<body>
<div class="container small">
    <%
        Student student = (Student) request.getAttribute("student");
        boolean editMode = student != null;
    %>

    <h1><%= editMode ? "Edit Student" : "Add New Student" %></h1>

    <form action="<%= editMode ? "/students/update" : "/students/insert" %>" method="post">
        <% if (editMode) { %>
            <input type="hidden" name="id" value="<%= student.getId() %>">
        <% } %>

        <label>Name</label>
        <input type="text" name="name" required value="<%= editMode ? student.getName() : "" %>">

        <label>Email</label>
        <input type="email" name="email" required value="<%= editMode ? student.getEmail() : "" %>">

        <label>Course</label>
        <input type="text" name="course" required value="<%= editMode ? student.getCourse() : "" %>">

        <button type="submit">Save</button>
        <a class="btn secondary" href="/students/list">Cancel</a>
    </form>
</div>
</body>
</html>
