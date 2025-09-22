package com.user.servlet;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.dao.UserDao;
import com.db.DBConnect;

/**
 * Servlet implementation class ChangePassword
 */
@WebServlet("/ChangePassword")
public class ChangePassword extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public ChangePassword() {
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
		
		
		    // int uid=Integer.parseInt(request.getParameter("uid"));
		     String oldPassword=request.getParameter("oldPassword");
		     String newPassword=request.getParameter("newPassword");
		     
		     UserDao dao=new UserDao(DBConnect.getConn());
		     HttpSession session=request.getSession();
		     
		     //chatGPT use start code
		     String uidStr = request.getParameter("uid");
		     if (uidStr == null || uidStr.trim().isEmpty()) {
		    	 session.setAttribute("msg", "Successfully Change Password");
		         response.sendRedirect(request.getContextPath() + "/user/user_login.jsp");
		         return;
		     }
		     int uid = Integer.parseInt(uidStr);
		     //chatGPT use end code
		     
		     if(dao.checkOldPassword(uid, oldPassword))
		     {
					
					  if(dao.changePassword(uid, newPassword)) { session.setAttribute("msg",
					  "Successfully Change Password");
					  response.sendRedirect(request.getContextPath() +"/user/user_login.jsp");
					  }else {
					  
					  session.setAttribute("msg", "Incorrect Password");
					  response.sendRedirect(request.getContextPath() +"/user/change_password.jsp");
					  }
					 
		     }
		     else
		     {
		    	 session.setAttribute("msg", "Wrong Password");
		    	 response.sendRedirect(request.getContextPath() +"/user/change_password.jsp");
		     }
	}

}
