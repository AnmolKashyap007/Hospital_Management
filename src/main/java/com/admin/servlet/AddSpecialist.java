package com.admin.servlet;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.dao.SpecialistDao;
import com.db.DBConnect;


/**
 * Servlet implementation class AddSpecialist
 */
@WebServlet("/AddSpecialist")
public class AddSpecialist extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public AddSpecialist() {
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
		
		  String specName=request.getParameter("specName");
		  
		  SpecialistDao dao= new SpecialistDao(DBConnect.getConn());
		boolean f=  dao.addSpecialist(specName);
	      
		  HttpSession session=request.getSession();
		if(f)
		{
			session.setAttribute("msg", "Specialist Added");
			response.sendRedirect("admin/adminIndex.jsp");
		}
		else {
			session.setAttribute("msg","Something Wrong Try Again");
			response.sendRedirect(request.getContextPath() +"/admin/admin_login.jsp");
		}
	}

}
