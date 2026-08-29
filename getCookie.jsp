<%@ page import="javax.servlet.http.Cookie" %>

<!DOCTYPE html>
<html>
<head>
    <title>Get Cookie</title>
</head>
<body>

    <h2>Saved User Name</h2>

<%
    String username = null;

    Cookie[] cookies = request.getCookies();

    if (cookies != null) {

        for (Cookie cookie : cookies) {

            if ("username".equals(cookie.getName())) {

                username = cookie.getValue();

                break;
            }
        }
    }

    if (username != null) {
%>

        <p>
            User Name:
            <strong><%= username %></strong>
        </p>

<%
    } else {
%>

        <p>No username cookie found.</p>

<%
    }
%>

    <br>

    <a href="index.html">Go Back</a>

</body>
</html>
