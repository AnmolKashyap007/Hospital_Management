<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>User Home Page</title>

<%@include file="/component/allcss.jsp" %>

<style type="text/css">
body {
  background-image: url("<%= request.getContextPath() %>/img/doc4.jpeg");
  background-size: cover;
  background-repeat: no-repeat;
  background-position: center;
  height: 100vh;
}

.paint-card{
    box-shadow: 0 0 10px 0 rgba(0,0,0,0.3);
}

</style>

</head>
<body>
<%@include file="/user/userNavbar.jsp" %>
<h1 style="text-align: center;color: orange;">User Index</h1>

</body>
</html>