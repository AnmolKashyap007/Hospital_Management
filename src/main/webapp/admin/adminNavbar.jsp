<nav class="navbar navbar-expand-lg navbar-dark bg-success">
  <div class="container-fluid">
    <a class="navbar-brand" href="<%=request.getContextPath()%>/common_jsp/index.jsp">
    <i class="fa-solid fa-house-medical"></i>Medi Home</a>
   
    <button class="navbar-toggler" type="button" data-bs-toggle="collapse" 
    data-bs-target="#navbarSupportedContent" aria-controls="navbarSupportedContent"
     aria-expanded="false" aria-label="Toggle navigation">
      <span class="navbar-toggler-icon"></span>
    </button>
    
    <div class="collapse navbar-collapse" id="navbarSupportedContent">
      <ul class="navbar-nav ms-auto mb-2 mb-lg-0">
      
        <li class="nav-item"><a class="nav-link active" aria-current="page" href="<%=request.getContextPath()%>/admin/adminIndex.jsp">Home</a></li>
        <li class="nav-item"><a class="nav-link active" href="<%=request.getContextPath()%>/admin/doctor.jsp">Doctor</a></li>
          <li class="nav-item"><a class="nav-link active" href="<%=request.getContextPath()%>/admin/view_doctor.jsp">View Doctor</a></li>
        <li class="nav-item"><a class="nav-link active" href="<%=request.getContextPath()%>/admin/view_patient.jsp">Patient</a></li>
       
        <%-- <li class="nav-item"><a class="nav-link active" href="<%=request.getContextPath()%>/admin/view_patient.jsp">View Patient</a></li> --%>
       <%--  <li class="nav-item"><a class="nav-link" href="<%=request.getContextPath()%>/user/user_login.jsp">User</a></li> --%>
        
         
        <li class="nav-item dropdown">
          <a class="nav-link dropdown-toggle active" href="#" id="navbarDropdown" role="button"
           data-bs-toggle="dropdown" aria-expanded="false">
            Admin
          </a>
          <ul class="dropdown-menu" aria-labelledby="navbarDropdown">
            <li><a class="dropdown-item" href="<%=request.getContextPath()%>/AdminLogout">Logout</a></li>
            
          </ul>
        </li>
       
      </ul>
     
    </div>
  </div>
</nav>