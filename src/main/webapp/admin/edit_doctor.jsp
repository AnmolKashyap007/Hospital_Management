<%@page import="com.entity.Doctor"%>
<%@page import="com.dao.DoctorDao"%>
<%@page import="com.entity.Specialist"%>
<%@page import="java.util.List"%>
<%@page import="com.db.DBConnect"%>
<%@page import="com.dao.SpecialistDao"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<%@include file="/component/allcss.jsp"%>

<style type="text/css">
.paint-card{
    box-shadow: 0 0 10px 0 rgba(0,0,0,0.3);
}


</style>

</head>
<body>
    <%@include file="/admin/adminNavbar.jsp" %>
    
      <div class="container-fluid p-3">
         <div class="row">
         
             <div class="col-md-4 offset-md-4">
                 <div class="card paint-card">
                    <div class="card-body">
                       <p class="fs-3 text-center ">Edit Doctor Details</p>
                       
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
               int id=Integer.parseInt(request.getParameter("id"));
                DoctorDao dao2=new DoctorDao(DBConnect.getConn());
              Doctor d=  dao2.getDoctorById(id);
                %>
          
          <form action="<%=request.getContextPath()%>/UpdateDoctor"method="post">
               
                 <div class="mb-3">
                <label class="form-label">Full Name</label>
                <input name="fullname"type="text" class="form-control" required="required"value="<%=d.getFullName() %>">
               </div>               
               
                <div class="mb-3">
                <label class="form-label">DOB</label>
                <input name="dob"type="date" class="form-control" required="required"value="<%=d.getDob() %>">
               </div>
               
                <div class="mb-3">
                <label class="form-label">Qualification</label>
                <input name="qualification"type="text" class="form-control" required="required" value="<%=d.getQualification() %>">
               </div>
               
                <div class="mb-3">
                <label class="form-label">Specialist</label>
                <select name="spec" class="form-control" required="required" > 
                <option><%=d.getSpecialist() %></option>
                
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
                <input name="email"type="email" class="form-control" required="required" value="<%=d.getEmail() %>">
               </div>
               
                <div class="mb-3">
                <label class="form-label">Phone No.</label>
                <input name="phone"type="text" class="form-control" required="required" value="<%=d.getPhone() %>">
               </div>
               
                <div class="mb-3">
                <label class="form-label">Password</label>
                <input name="password"type="text" class="form-control" required="required" value="<%=d.getPassword() %>">
               </div>
               
               <input type="hidden" name="id" value="<%=d.getId() %>">
               
               <div class="mb-3 text-center">
               <button type="submit" class="btn btn-primary col-md-12">Update</button>
               </div>
               
          </form>                    
                    </div>                 
                 </div>
             </div>
         
         
         
         
         
         
         
         </div>      
      </div>
</body>
</html>