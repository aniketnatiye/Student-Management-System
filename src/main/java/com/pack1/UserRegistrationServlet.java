package com.pack1;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
@WebServlet("/reg")
public class UserRegistrationServlet extends HttpServlet
{

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException 
	{
		UserBean bean = new UserBean();
		
		bean.setU_name(req.getParameter("uname"));
		bean.setU_pwd(req.getParameter("upwd"));
		bean.setU_fname(req.getParameter("ufname"));
		bean.setU_lname(req.getParameter("ulname"));
		bean.setU_mail(req.getParameter("umail"));
		bean.setU_phone(req.getParameter("uphone"));
		
		
		UserRegisterDAO dao_obj = new UserRegisterDAO();
		int rowCount =dao_obj.insert_NewUserRecord(bean);
		if(rowCount==0)
		{
			req.setAttribute("msg", "Data Not Insterted");
			req.getRequestDispatcher("Register.jsp").forward(req, resp);
		}
		else 
		{
			req.setAttribute("msg", "Data Insterted");
			req.getRequestDispatcher("Register.jsp").forward(req, resp);
		}
	}
	
}