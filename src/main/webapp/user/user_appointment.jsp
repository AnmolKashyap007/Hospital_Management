<%@page import="com.entity.Doctor"%>
<%@page import="java.util.List"%>
<%@page import="com.db.DBConnect"%>
<%@page import="com.dao.DoctorDao"%>
<%@page import="javax.print.Doc"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>

      <%@include file="/component/allcss.jsp" %>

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

}

</style>       

</head>
<body>

      <%@include file="/user/userNavbar.jsp" %>
      
      <div class="container-fulid backImg p-5">
          <p class="text-center fs-2 text-white"> </p>
       </div>
       
          <div class="container p-3">
             <div class="row">
               <div class="col-md-6 p-5">
               <img class="img-fluid" alt="" src="<%= request.getContextPath() %>/img/hos2.jpeg" style="height: 100%"width="150%"> 
               </div>
               
           <div class="col-md-6">
              <div class="card paint-card">
                <div class="card-body">
                  <p class="text-center fs-3">User Appointment</p>
                  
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
          
           <form class="row g-3" action="<%= request.getContextPath() %>/AppointmentServlet" method="post">
            
            <input type="hidden" name="userid" value="${userObj.id }">
            
            <div class="col-md-6">
            <label for="inputEmail4" class="form-label">Full Name</label>
            <input type="text" class="form-control" name="fullname" required="required">
            </div>
            
            <div class="col-md-6">
            <label>Gender</label>
            <select class="form-control" name="gender" required="required">
            <option value="male">Male</option>
            <option value="female">Female</option>
            </select>
            </div>
            
            <div class="col-md-6">
            <label for="inputEmail4" class="form-label">Age</label>
            <input type="text" class="form-control" name="age" required="required">
            </div>
            
            <div class="col-md-6">
            <label for="inputEmail4" class="form-label">Appointment Date</label>
            <input type="date" class="form-control" name="appointment_date" required="required">
            </div>
            
            <div class="col-md-6">
            <label for="inputEmail4" class="form-label">Email</label>
            <input type="email" class="form-control" name="email" required="required">
            </div>
            
            <div class="col-md-6">
            <label for="inputEmail4" class="form-label">Phone</label>
            <input type="number" class="form-control" name="phone" required="required">
            </div>
            
            <div class="col-md-6">
            <label for="inputEmail4" class="form-label">Diseases</label>
            <input type="text" class="form-control" name="diseases" required="required">
            </div>
            
            <div class="col-md-6">
            <label for="inputPassword4" class="form-label">Doctor</label>
            <select class="form-control" name="doct" required="required">
            <option value="male">---select---</option>
            <% DoctorDao dao=new DoctorDao(DBConnect.getConn());
            		List<Doctor> list=dao.getAllDoctor();
            		for(Doctor d:list)
            		{%>
            		<option value="<%=d.getId() %>"><%=d.getFullName() %> (<%=d.getSpecialist() %>)</option>
            		<% 
            		}
            		%>
            
            </select>
            </div>
            
            <div class="col-md-12">
            <label>Full Address</label>
            <textarea name="address" class="form-control" rows="" cols="" required="required"></textarea>
            </div>
            
               <%
    Object userObj = session.getAttribute("userObj");
    if (userObj == null) {
%>
    <div class="text-center">
        <a href="user_login.jsp" class="btn btn-warning">Login to Submit Appointment</a>
    </div>
<%
    } else {
%>
    <button type="submit" class="col-md-6 offset-md-3 btn btn-success">Submit</button>
<%
    }
%>
               
           
           </form>
                </div>
              </div>
           </div>
             </div>
          
          
      </div>
      
      

</body>
</html>