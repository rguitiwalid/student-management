<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>${empty student.id ? "Add" : "Edit"} Student</title>
    <style>
        body { font-family: sans-serif; max-width: 400px; margin: 2rem auto; padding: 0 1rem; }
        label { display: block; margin-top: 1rem; font-weight: bold; }
        input { width: 100%; padding: 0.5rem; margin-top: 0.3rem; box-sizing: border-box; border: 1px solid #ccc; border-radius: 4px; }
        button { margin-top: 1.5rem; padding: 0.6rem 1.5rem; background: #4a4aad; color: white; border: none; border-radius: 4px; cursor: pointer; }
        a { display: inline-block; margin-top: 1rem; color: #4a4aad; }
    </style>
</head>
<body>
    <h1>${empty student.id ? "Add" : "Edit"} Student</h1>
    <form method="post" action="students">
        <input type="hidden" name="id" value="${student.id}"/>
        <label>Name
            <input type="text" name="name" value="${student.name}" required/>
        </label>
        <label>Email
            <input type="email" name="email" value="${student.email}" required/>
        </label>
        <label>Age
            <input type="number" name="age" value="${student.age}" min="1" required/>
        </label>
        <button type="submit">${empty student.id ? "Add" : "Save"}</button>
    </form>
    <a href="students">Back to list</a>
</body>
</html>
