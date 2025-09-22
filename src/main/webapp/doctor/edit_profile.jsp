<%@page import="com.entity.Specialist"%>
<%@page import="java.util.List"%>
<%@page import="com.db.DBConnect"%>
<%@page import="com.dao.SpecialistDao"%>
<%@page import="com.entity.Doctor"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Profile</title>

<%@include file="/component/allcss.jsp"%>

<style type="text/css">

.paint-card{
    box-shadow: 0 0 10px 0 rgba(0,0,0,0.3);
}

</style>

</head>
<body>
<%@include file="/doctor/doctorNavbar.jsp" %>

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
          
          
           <div class="container p-4">
          <div class="row">
            <div class="col-md-4">
            <div class="card paint-card">
            
              <p class="text-center fs-3"> Change Password</p>
                <div class="card-body">
                   
                   <form action="<%= request.getContextPath() %>/DoctorPasswordChange" method="post">
                      
                      <div class="mb-3">
                         <label>Enter new Password</label>
                         <input type="password" name="newPassword" class="form-control"required="required">
                      </div>
                      
                       <div class="mb-3">
                         <label>Enter Old Password</label>
                         <input type="password" name="oldPassword" class="form-control"required="required">
                      </div>
                       <input type="hidden" name="uid" value="${doctObj.id }">
                      <button class="btn btn-success col-md-12">Change Password</button>
                   
                   </form>
                   
                </div>
            </div>
            </div>
            
            <div class="col-md-5 offset-md-2">
            <div class="card paint-card">
            <p class="text-center fs-3">Edit Profile</p>
            <div class="card-body"> 
            <form action="<%=request.getContextPath()%>/EditProfile"method="post">
               
                 <div class="mb-3">
                <label class="form-label">Full Name</label>
                <input name="fullname"type="text" class="form-control" required="required" value="${doctObj.fullName }">
               </div>               
               
                <div class="mb-3">
                <label class="form-label">DOB</label>
                <input name="dob"type="date" class="form-control" required="required" value="${doctObj.dob }">
               </div>
               
                <div class="mb-3">
                <label class="form-label">Qualification</label>
                <input name="qualification"type="text" class="form-control" required="required" value="${doctObj.qualification }">
               </div>
               
                <div class="mb-3">
                <label class="form-label">Specialist</label>
                <select name="spec" class="form-control" required="required">
                <option>${doctObj.specialist }</option>
                
                <% SpecialistDao dao= new SpecialistDao(DBConnect.getConn());
                List<Specialist> list=dao.getAllSpecialist();
                for(Specialist s:list)
                {%>
                <option><%=s.getSpecialistName() %></option>
                <%}
                %>
                </select>
                
               </div>
               
                <div class="mb-3">
                <label class="form-label">Email</label>
                <input name="email"type="email" class="form-control" required="required" readonly value="${doctObj.email}">
               </div>
               
                <div class="mb-3">
                <label class="form-label">Phone No.</label>
                <input name="phone"type="text" class="form-control" required="required" value="${doctObj.phone }">
               </div>
               
               <input type="hidden" name="id" value="${doctObj.id }">
               
               <div class="mb-3 text-center">
               <button type="submit" class="btn btn-success">Update</button>
               </div>
               
                  </form>      
                 </div>
               </div>
              </div>            
            </div>
          </div>
        

</body>
</html>