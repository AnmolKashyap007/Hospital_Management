package com.user.servlet;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.dao.AppointmentDao;
import com.db.DBConnect;
import com.entity.Appointment;

/**
 * Servlet implementation class AppointmentServlet
 */
@WebServlet("/AppointmentServlet")
public class AppointmentServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public AppointmentServlet() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		response.getWriter().append("Served at: ").append(request.getContextPath());
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		   int userId = Integer.parseInt(request.getParameter("userid"));
		   String fullname=request.getParameter("fullname");
		   String gender=request.getParameter("gender");
		   String age=request.getParameter("age");
		   String appointment_date=request.getParameter("appointment_date");
		   String email=request.getParameter("email");
		   String phone=request.getParameter("phone");
		   String diseases=request.getParameter("diseases");
		   int doctor_id=Integer.parseInt(request.getParameter("doct"));
		   String address=request.getParameter("address");
		   
		   Appointment ap= new Appointment(userId, fullname, gender, age, appointment_date, email, phone, diseases, doctor_id, address, "Pending");
	
	        AppointmentDao dao=new AppointmentDao(DBConnect.getConn());
	        HttpSession session=request.getSession();
	        
	        if(dao.addAppointment(ap))
	        {
	        	session.setAttribute("msg", "Appointment successfully Registered");
	        	response.sendRedirect(request.getContextPath() +"/user/user_appointment.jsp");
	        }
	        else
	        {
	        	session.setAttribute("msg", "Something Wrong");
	            response.sendRedirect(request.getContextPath() +"/user/user_appointment.jsp");
	        }
	        }

}
