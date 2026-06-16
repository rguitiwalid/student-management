<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Student Management</title>
    <style>
        body { font-family: sans-serif; max-width: 800px; margin: 2rem auto; padding: 0 1rem; }
        table { width: 100%; border-collapse: collapse; margin-top: 1rem; }
        th, td { padding: 0.6rem 1rem; border: 1px solid #ddd; text-align: left; }
        th { background: #4a4aad; color: white; }
        tr:nth-child(even) { background: #f5f5f5; }
        a.btn { padding: 0.4rem 0.8rem; background: #4a4aad; color: white; text-decoration: none; border-radius: 4px; }
        a.btn-danger { background: #c0392b; }
        a.btn-sm { font-size: 0.85rem; padding: 0.3rem 0.6rem; }
    </style>
</head>
<body>
    <h1>Students</h1>
    <a class="btn" href="students?action=new">+ Add Student</a>
    <table>
        <tr><th>ID</th><th>Name</th><th>Email</th><th>Age</th><th>Actions</th></tr>
        <c:forEach var="s" items="${students}">
        <tr>
            <td>${s.id}</td>
            <td><c:out value="${s.name}"/></td>
            <td><c:out value="${s.email}"/></td>
            <td>${s.age}</td>
            <td>
                <a class="btn btn-sm" href="students?action=edit&id=${s.id}">Edit</a>
                <a class="btn btn-sm btn-danger" href="students?action=delete&id=${s.id}"
                   onclick="return confirm('Delete this student?')">Delete</a>
            </td>
        </tr>
        </c:forEach>
    </table>
</body>
</html>
