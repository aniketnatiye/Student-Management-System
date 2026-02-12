package com.pack1;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.Cookie;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
@WebServlet("/edit")
public class EditProfileServlet extends HttpServlet
{

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException 
	{
		Cookie arr[] = req.getCookies();
		String fname=null;
		if(arr==null)
		{
			req.setAttribute("msg", "Session expired!!!");
			req.getRequestDispatcher("Register.jsp").forward(req, res);
		}
		else 
		{
			for(Cookie c:arr)
			{
				if("ck1".equals(c.getName()))
				{
					fname =c.getValue();
				}
			}
			req.setAttribute("fname", fname);
			req.getRequestDispatcher("EditProfile.jsp").forward(req, res);
		}
	}
	
}