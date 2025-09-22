<%@ page import="com.entity.Doctor" %>

<%
    Object obj = session.getAttribute("doctObj");
    Doctor doctor = null;
    if (obj != null && obj instanceof Doctor) {
        doctor = (Doctor) obj;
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

        <li class="nav-item">
          <a class="nav-link active" href="<%=request.getContextPath()%>/doctor/doctorIndex.jsp">Home</a>
        </li>

        <li class="nav-item">
          <a class="nav-link active" href="<%=request.getContextPath()%>/doctor/patient.jsp">Patient</a>
        </li>

        <% if (doctor != null) { %>
        <li class="nav-item dropdown">
          <a class="nav-link dropdown-toggle btn btn-light text-dark" href="#" id="navbarDropdown" role="button"
            data-bs-toggle="dropdown" aria-expanded="false">
            <i class="fas fa-user-circle"></i> <%= doctor.getFullName() %>
          </a>
          <ul class="dropdown-menu dropdown-menu-end" aria-labelledby="navbarDropdown">
            <li><a class="dropdown-item" href="<%=request.getContextPath()%>/doctor/edit_profile.jsp">Edit Profile</a></li>
            <li><a class="dropdown-item" href="<%=request.getContextPath()%>/doctor/change_password.jsp">Change Password</a></li>
            <li><a class="dropdown-item" href="<%=request.getContextPath()%>/DoctorLogout">Logout</a></li>
          </ul>
        </li>
        <% } %>

      </ul>
    </div>
  </div>
</nav>
