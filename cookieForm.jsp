<%@ page import="javax.servlet.http.Cookie" %>

<%
    String username = request.getParameter("username");

    if (username != null && !username.trim().isEmpty()) {

        Cookie userCookie = new Cookie("username", username);

        // Cookie will remain for 1 hour
        userCookie.setMaxAge(60 * 60);

        response.addCookie(userCookie);
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Cookie Saved</title>
</head>
<body>

<%
    if (username != null && !username.trim().isEmpty()) {
%>

        <h2>Cookie Saved Successfully!</h2>

        <p>
            Welcome, <strong><%= username %></strong>
        </p>

        <a href="getCookie.jsp">View Saved User Name</a>

<%
    } else {
%>

        <h2>Please enter a valid User Name.</h2>

        <a href="index.html">Go Back</a>

<%
    }
%>

</body>
</html>
