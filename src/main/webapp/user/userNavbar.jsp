<%@ page import="com.entity.User" %> <!-- Replace with actual package of User class -->

<%
    Object obj = session.getAttribute("userObj");
    User user = null;
    if (obj != null && obj instanceof User) {
        user = (User) obj;
    }
%>

<nav class="navbar navbar-expand-lg navbar-dark bg-success">
  <div class="container-fluid">
    <a class="navbar-brand" href="<%=request.getContextPath()%>/common_jsp/index.jsp">
      <i class="fa-solid fa-house-medical"></i> Medi Home
    </a>

    <button class="navbar-toggler" type="button" data-bs-toggle="collapse"
      data-bs-target="#navbarSupportedContent" aria-controls="navbarSupportedContent"
      aria-expanded="false" aria-label="Toggle navigation">
      <span class="navbar-toggler-icon"></span>
    </button>

    <div class="collapse navbar-collapse" id="navbarSupportedContent">
      <ul class="navbar-nav ms-auto mb-2 mb-lg-0">

        <% if (user == null) { %>
            <li class="nav-item"><a class="nav-link active" 
              href="<%=request.getContextPath()%>/doctor.jsp">Doctor</a></li>

            <li class="nav-item"><a class="nav-link active" 
            href="<%=request.getContextPath()%>/user/user_appointment.jsp">Appointment</a></li>

            <li class="nav-item"><a class="nav-link active" 
              href="<%=request.getContextPath()%>/user/user_login.jsp">User</a></li>
        <% } else { %>
        
        
        
            <li class="nav-item"><a class="nav-link active"
              aria-current="page" href="<%=request.getContextPath()%>/user/user_appointment.jsp">Appointment</a></li>

            <li class="nav-item"><a class="nav-link active"
              aria-current="page" href="<%=request.getContextPath()%>/user/view_appointment.jsp">View Appointment</a></li>

            <li class="nav-item dropdown active">
              <a class="nav-link dropdown-toggle active" href="#" id="navbarDropdown" role="button"
                data-bs-toggle="dropdown" aria-expanded="false"style="color: silver;">
               <i class="fa-solid fa-user"></i> <%= user.getFullname() %>
              </a>
              <ul class="dropdown-menu" aria-labelledby="navbarDropdown">
                <li><a class="dropdown-item" href="<%=request.getContextPath()%>/user/change_password.jsp">Change Password</a></li>
                <li><a class="dropdown-item" href="<%=request.getContextPath()%>/UserLogout">Logout</a></li>
              </ul>
            </li>
        <% } %>

      </ul>
    </div>
  </div>
</nav>
