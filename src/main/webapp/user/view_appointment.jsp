<%@page import="com.entity.User"%>
<%@page import="com.entity.Doctor"%>
<%@page import="com.dao.DoctorDao"%>
<%@page import="com.entity.Appointment"%>
<%@page import="java.util.List"%>
<%@page import="com.db.DBConnect"%>
<%@page import="com.dao.AppointmentDao"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>View Appointment</title>

   <%@include file="/component/allcss.jsp" %>

<style type="text/css">
.image-container {
    height: 100%;
    min-height: 100%;
}

.full-cover-img {
    width: 100%;
    height: 100%;
    object-fit: cover;
    border-radius: 10px;
    box-shadow: 0 0 10px rgba(0,0,0,0.4);
}



body {


  background-image: url("<%= request.getContextPath() %>/img/hos3.jpeg");
  background-size: cover;
  background-repeat: no-repeat;
  background-position: center;
  height: 100vh;
}



.paint-card {
    box-shadow: 0 0 10px 0 rgba(0,0,0,0.3);
    height: 100%;
}

</style>
</head>
<body>
      <%@include file="/user/userNavbar.jsp" %>
      
      <div class="container-fulid backImg p-5">
        <p class="text-center fs-2 text-white">View Appointment</p>
      </div>
      
      <div class="container p-3">
        <div class="row d-flex align-items-stretch">
          <div class="col-md-9 d-flex flex-column">
             <div class="card paint-card">
              <div class="card-body">
               <p class="fs-4 fw-bold text-center text-success">Appointment List</p>
                 <table class="table">
                   <thead>
                      <tr>
                         <th scope="col">Full Name</th>
                         <th scope="col">Gender</th>
                         <th scope="col">Age</th>
                         <th scope="col">Appointment Date</th>
                         <th scope="col">Diseases</th>
                         <th scope="col">Doctor Name</th>
                         <th scope="col">Status</th>
                      </tr>
                   </thead>

                   <tbody>
                   <%
                   User u=(User) session.getAttribute("userObj");
                   AppointmentDao dao= new AppointmentDao(DBConnect.getConn());
                   DoctorDao dao2=new DoctorDao(DBConnect.getConn());
                   List<Appointment> list=dao.getAllAppointmentByUserLogin(u.getId());
                   for(Appointment ap:list)
                	 
                   {
                	   Doctor d= dao2.getDoctorById(ap.getDoctorId());
                   %>
                   
                	   
                 
                        <tr>
                            <th><%=ap.getFullname() %></th>
                            <td><%=ap.getGender() %></td>
                            <td><%=ap.getAge() %></td>
                            <td><%=ap.getAppointment_date() %></td>
                            <td><%=ap.getDiseases() %></td>
                            <td><%=d.getFullName() %></td>
                            
                            <!-- this is my code  -->
                            <%-- <td><% if("pending".equals(ap.getStatus())){ %>
                            	   <span class="badge bg-warning text-dark">Pending</span>
                            	      <!-- <span class="badge bg-warning">Pending</span> -->
                           <% }else{%>
                            	<span class="badge bg-success"><%= ap.getStatus() %></span>
                            	<%}
                            	%></td> --%>
                            	
                            	<!-- this is chatGPT used code  -->
                            	   <td>
  <% 
    String status = ap.getStatus();
    if("pending".equalsIgnoreCase(status)) { 
  %>
      <span class="badge bg-warning text-dark">Pending</span>
  <% 
    } else if ("approved".equalsIgnoreCase(status)) {
  %>
      <span class="badge bg-success">Approved</span>
  <% 
    } else if ("cancelled".equalsIgnoreCase(status)) {
  %>
      <span class="badge bg-danger">Cancelled</span>
  <% 
    } else {
  %>
      <span class="badge bg-secondary"><%= status %></span>
  <% } %>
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
          
                <div class="col-md-3 p-0 d-flex flex-column">
  <div class="image-container">
    <img src="<%= request.getContextPath() %>/img/var-an.jpg" class="full-cover-img" alt="Hospital Image">
  </div>
</div>

          </div>
      </div>
        

</body>
</html>