package com.pack1;

import java.io.IOException;

import jakarta.servlet.ServletContext;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.Cookie;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
@WebServlet("/logout")
public class LogoutServlet extends HttpServlet
{

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException 
	{
		Cookie arr[] = req.getCookies();
		if(arr==null)
		{
			req.setAttribute("msg", "session expired");
			req.getRequestDispatcher("Register.jsp").forward(req, res);
		}
		else 
		{
			ServletContext context = req.getServletContext();
			context.removeAttribute("UserBean");
			arr[0].setMaxAge(0);
			res.addCookie(arr[0]);
			req.setAttribute("msg", "User logged out sucessfully!!!");
			req.getRequestDispatcher("Register.jsp").forward(req, res);
		}
	}
	
}
