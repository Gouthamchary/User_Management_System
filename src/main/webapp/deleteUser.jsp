<%@ page import= "com.codegnan.app.javawebapp06.database.UserDatabase" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Title</title>
</head>
<body>
   <%
            int userId = Integer.parseInt(request.getParameter("userid"));

            UserDatabase userDatabase = new UserDatabase();
            boolean isUserDeleted = userDatabase.deleteByUserId(userId);
            if (isUserDeleted) {
       %>
               <h1>User successfully removed!!!</h1>
       <%
             } else {
       %>
               <h1>Invalid User ID. Please try again later</h1>
               <a href="deleteUserForm.html">Try Again</a>
       <%
           }
       %>
</body>
</html>