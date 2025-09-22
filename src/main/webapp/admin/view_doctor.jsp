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
         
           <div class="col-md-12">
             <div class="card paint-card">
                <div class="card-body">
                    <p class="fs-3 text-center">Doctor Details</p>
                    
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
                    <thead>
                    <tr>
                         <th scope="col">Full Name</th>
                         <th scope="col">DOB</th>
                         <th scope="col">Qualification</th>
                         <th scope="col">Specialist</th>
                         <th scope="col">Email</th>
                         <th scope="col">Phone No.</th>
                         <th scope="col">Action</th>
                    </tr>
                    </thead>
                      
                        <tbody>
                        <%
                          DoctorDao dao2=new DoctorDao(DBConnect.getConn());
                          List<Doctor> list2=dao2.getAllDoctor();
                          for(Doctor d:list2)
                          {%>
                          <tr>
                          <td><%=d.getFullName() %></td>
                          <td><%=d.getDob() %></td>
                          <td><%=d.getQualification() %></td>
                          <td><%=d.getSpecialist() %></td>
                          <td><%=d.getEmail() %></td>
                          <td><%=d.getPhone() %></td>
                          <td>
                          <a href="edit_doctor.jsp?id=<%=d.getId() %>" class="btn btn-sm btn-primary">Edit</a>
                          <a href="<%=request.getContextPath()%>/DeleteDoctor?id=<%=d.getId() %>" class="btn btn-sm btn-danger">Delete</a>
                          </td>
                          </tr>
                          <%} %>
                        </tbody>
                    
                    </table>
                </div>             
             </div>
           
           </div>
         
         
         
         
         </div>      
      </div>
</body>
</html>