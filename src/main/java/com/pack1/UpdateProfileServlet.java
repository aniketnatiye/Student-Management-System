package com.pack1;

import java.io.IOException;

import javax.management.RuntimeErrorException;

import jakarta.servlet.ServletContext;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.Cookie;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
@WebServlet("/update")
public class UpdateProfileServlet extends HttpServlet
{

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException 
	{
		Cookie arr[] = req.getCookies();
		String fname=null;
		if(arr==null)
		{
			req.setAttribute("msg", "session expired");
			req.getRequestDispatcher("Register.jsp").forward(req, res);
		}
		else
		{
			ServletContext context = req.getServletContext();
			UserBean ub = (UserBean)context.getAttribute("UserBean");
			
			ub.setU_fname(req.getParameter("f_name"));
			ub.setU_lname(req.getParameter("l_name"));
			ub.setU_mail(req.getParameter("mail_id"));
			ub.setU_phone(req.getParameter("phn_no"));
			
			int rowCount = new UpdateProfileDAO().updateData(ub);
			if(rowCount>0)
			{
				req.setAttribute("msg", "Profile Updated!!!");
				for(Cookie c:arr)
					if("ck1".equals(c.getName()))
						fname=c.getValue();
				req.setAttribute("fname", fname);
				req.getRequestDispatcher("UpdateProfile.jsp").forward(req, res);
			}
			else 
			{
				throw new RuntimeException("Technical error!!!");
			}
		}
	}
	
}
