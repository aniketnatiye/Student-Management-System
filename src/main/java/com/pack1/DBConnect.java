package com.pack1;

import java.sql.Connection;
import java.sql.DriverManager;


public class DBConnect 
{
	private static Connection con;
	
	static
	{
		try
		{
			Class.forName("oracle.jdbc.driver.OracleDriver");
			con = DriverManager.getConnection(DBinfo.dbURL,DBinfo.dbname,DBinfo.dbpwd);
		} 
		catch (Exception e) 
		{
			e.printStackTrace();
		}
		
	}
	public static Connection connect()
	{
		return con;
	}
}
