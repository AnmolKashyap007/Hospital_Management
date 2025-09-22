<%@page import="com.db.DBConnect"%>
<%@page import="com.dao.DoctorDao"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Doctor Index Page</title>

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
<%@include file="/doctor/doctorNavbar.jsp" %>
<h1 style="text-align: center;color: orange;">Doctor Index</h1>  

         <!-- ✅ Session Message Display Block -->
          <%
            String msg = (String) session.getAttribute("msg");
            if (msg != null) {
              String alertClass = msg.toLowerCase().contains("success") ? "alert-success" : "alert-danger";
          %>
              <div class="alert <%= alertClass %> text-center" role="alert">
                <%= msg %>
              </div>
          <%
              session.removeAttribute("msg");
            }
          %>
          <!-- ✅ End of Message Display -->
          
          <%
        Doctor d=(Doctor)  session.getAttribute("doctObj");
          DoctorDao dao=new DoctorDao(DBConnect.getConn());
          %>
          
          <div class="container p-5">
             <div class="row">
                <div class="col-md-4 offset-md-2">
                  <div class="card paint-card">
                    <div class="card-body text-center text-success">
                    <i class="fas fa-user-md fa-3x"></i><br>
                    <p class="fs-4 text-center">Doctor <br><%=dao.countDoctor() %></p>
                    </div>
                  </div>
                </div>
                
                <div class="col-md-4 ">
                  <div class="card paint-card">
                    <div class="card-body text-center text-success">
                    <i class="far fa-calendar-check fa-3x"></i><br>
                    <p class="fs-4 text-center">Total Appointment <br><%=dao.countAppointmentByDoctorId(d.getId()) %></p>
                    </div>
                  </div>
                </div>
                
             </div>
          </div>
     

</body>
</html>