<%@page import="com.entity.Appointment"%>
<%@page import="com.db.DBConnect"%>
<%@page import="com.dao.AppointmentDao"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Doctor Comment Page</title>

  <%@include file="/component/allcss.jsp"%>

<style type="text/css">
<%-- body {
  background-image: url("<%= request.getContextPath() %>/img/hos3.jpeg");
  background-size: cover;
  background-repeat: no-repeat;
  background-position: center;
  height: 100vh;
} --%>



.paint-card{
    box-shadow: 0 0 10px 0 rgba(0,0,0,0.3);
}



.backImg {
background: linear-gradient(rgba(0 , 0, 0, .4),rgba(0, 0, 0, .4)),url("<%= request.getContextPath() %>/img/hos2.jpeg");
height: 20vh;
width: 100%;
background-size: cover;
background-repeat: no-repeat;



</style>
  

</head>
<body>
  
   <%
    // Check if doctObj is in session
    Object doctObj = session.getAttribute("doctObj");
    if (doctObj == null) {
        response.sendRedirect("doctor_login.jsp");
    }
%>
   
   
       <%@include file="/doctor/doctorNavbar.jsp" %>
       <div class="container-fulid backImg p-5">
           <p class="text-center fs-2 text-white"></p>
       </div>
       
       <div class="col-md-6 offset-md-3">
          <div class="card paint-card">
             <div class="card-body">
                <p class="text-center fs-4">Patient Comment</p>
                <%
                int id=Integer.parseInt(request.getParameter("id"));
                AppointmentDao dao=new AppointmentDao(DBConnect.getConn());
               Appointment ap= dao.getAllAppointmentById(id);
                %>
                   <form class="row" action="<%= request.getContextPath() %>/UpdateStatus"method="post">
                   <div class="col-md-6">
                      <label>Patient Name</label>
                      <input type="text" class="form-control" readonly value="<%=ap.getFullname() %>">
                   </div>
                   
                   <div class="col-md-6">
                      <label>Age</label>
                      <input type="text" class="form-control" readonly value="<%=ap.getAge() %>">
                   </div>
                   
                   <div class="col-md-6">
                      <label>Phone</label>
                      <input type="text" class="form-control" readonly value="<%=ap.getPhone() %>">
                   </div>
                   
                   <div class="col-md-6">
                      <label>Diseases</label>
                      <input type="text" class="form-control" readonly value="<%=ap.getDiseases() %>">
                   </div>
                   
                   <div class="col-md-12">
                   <br>
                   <label>Comment</label>
                   <textarea name="comm" class="form-control" rows="3" cols="" required="required"></textarea>
                   </div>
                   
                   <input type="hidden" name="id"value="<%=ap.getId() %>">
                   <input type="hidden" name="did" value="<%=ap.getDoctorId() %>">
                   
                   <button class="mt-3 btn btn-primary col-md-6 offset-md-3">Submit</button>
                   
                   </form>
                
             </div>
          </div>
       </div>
       
</body>
</html>