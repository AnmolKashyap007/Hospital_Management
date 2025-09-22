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
import com.entity.User;



/**
 * Servlet implementation class UserRegister
 */
@WebServlet("/UserRegister")
public class UserRegister extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public UserRegister() {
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
		try {
			String fullname=request.getParameter("fullname");
			String email=request.getParameter("email");
			String phone=request.getParameter("phone");
			String address=request.getParameter("address");
			String password=request.getParameter("password");
	
		 User u=new User(fullname,email,phone,address,password);
		
		UserDao dao=new UserDao(DBConnect.getConn());
		
		HttpSession session=request.getSession();
		
		boolean f= dao.userRegister(u);
		
		if(f)
		{
			session.setAttribute("msg","Register successfull");
			response.sendRedirect(request.getContextPath() +"/user/signup.jsp");
		}
		else {
			session.setAttribute("msg","Something Wrong");
			response.sendRedirect(request.getContextPath() +"/user/signup.jsp");
			
		}
		
		}catch(Exception e) {
			e.printStackTrace();
		}
		/* doGet(request, response); */
	}

}
