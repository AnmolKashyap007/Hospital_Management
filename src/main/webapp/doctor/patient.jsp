<%@ page import="com.entity.Doctor" %>

<%@page import="java.util.List"%>
<%@page import="com.db.DBConnect"%>
<%@page import="com.dao.AppointmentDao"%>
<%@page import="com.entity.Appointment"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Patient Page</title>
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

  <%
    Doctor d = (Doctor) session.getAttribute("doctObj");
    if (d == null) {
        response.sendRedirect("doctor_login.jsp");
        return;
    }
%>

  
   <%@include file="/doctor/doctorNavbar.jsp" %>
      
      <div class="container p-3">
         <div class="row">
            <div class="col-md-12">
               <div class="card paint-card">
                  <div class="card-body">
                     <p class="fs-3 text-center">Patient Details</p>
                 
   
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
          
          <table class="table">
             <thead >
               <tr>
                  <th scope="col">Full Name</th>
                  <th scope="col">Gender</th>
                  <th scope="col">Age</th>
                  <th scope="col">Appointment Date</th>
                  <th scope="col">Email</th>
                  <th scope="col">Phone</th>
                  <th scope="col">Diseases</th>
                  <th scope="col">Status</th>
                  <th scope="col">Action</th>
               </tr>
             </thead>
                  <tbody>
             <%
             /*if any error unclose this line  *//* Doctor d=(Doctor)session.getAttribute("doctObj"); */
             AppointmentDao dao=new AppointmentDao(DBConnect.getConn());
             List<Appointment> list=dao.getAllAppointmentByDoctorLogin(d.getId());
             for(Appointment ap:list){%>
            	 
            	 <tr>
                      <th><%=ap.getFullname() %></th>
                      <td><%=ap.getGender() %></td>
                      <td><%=ap.getAge() %></td>
                      <td><%=ap.getAppointment_date() %></td>
                      <td><%=ap.getEmail() %></td>
                      <td><%=ap.getPhone() %></td>
                      <td><%=ap.getDiseases() %></td>
                      <td><%=ap.getStatus() %></td>
                      <td>
                      
                      <%
                      if("Pending".equals(ap.getStatus()))
                      {%>
                    	 <a href="<%= request.getContextPath() %>/doctor/comment.jsp?id=<%=ap.getId() %>" class="btn btn-success btn-sm">Comment</a> 
                      <%
                       }
                      else
                      {
                      %>
                    	<a href="#" class="btn btn-success btn-sm disabled">Comment</a>  
                      <%
                      }
                      %>
                     
                      </td>
                      
                      
                      
                   </tr> 
            <%  
            }
             %>
                 
                  
                  </tbody>
              </table>
              
                 </div>
               </div>
            </div>
         </div>
      
      </div>
   
</body>
</html>