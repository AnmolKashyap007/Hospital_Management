package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.entity.User;

public class UserDao {
private Connection conn;

public UserDao(Connection conn) {
	super();
	this.conn = conn;
}
      //user Registration
     public boolean userRegister(User u)
     {
    	 boolean f=false;
    	 try {
    		 
    		 String sql="insert into user_dtls(full_name,email,phone,address,password)values(?,?,?,?,?)";
    		 
    		 PreparedStatement ps=conn.prepareStatement(sql);
    		 ps.setString(1, u.getFullname());
    		 ps.setString(2, u.getEmail());
    		 ps.setString(3, u.getPhone());
    		 ps.setString(4, u.getAddress());
    		 ps.setString(5, u.getPassword());
    		 
    		 int i= ps.executeUpdate();
    		 if(i==1) {
    			 f=true;
    		 }
    	 }
    	 catch(Exception e) {
    		 e.printStackTrace();
    	 }
    	 return f;
     }
     
     //user Login Method
     public User Login(String em,String psw)
     {
    	 User u=null;
    	 try {
    		 
    		 String sql="select*from user_dtls where email=? and password=?";
    		 PreparedStatement ps=conn.prepareStatement(sql);
    		 ps.setString(1, em);
    		 ps.setString(2, psw);
    		 
    		 ResultSet rs=ps.executeQuery();
    		 
    		 while(rs.next())
    		 {
    			 u=new User();
    			 u.setId(rs.getInt(1));
    			 u.setFullname(rs.getString(2));
    			 u.setEmail(rs.getString(3));
    			 u.setPhone(rs.getString(4));
    			 u.setAddress(rs.getString(5));
    			 u.setPassword(rs.getString(6));
    		 }
			
		} catch (Exception e) {
		e.printStackTrace();
		}
    	 return u;
     }
     
     //user find old password method start
     //old password
       public boolean checkOldPassword(int userid,String oldPassword)
       {
    	   boolean f=false;
    	   try {
			String sql="select * from user_dtls where id=? and password=?";
			PreparedStatement ps=conn.prepareStatement(sql);
			ps.setInt(1, userid);
			ps.setString(2, oldPassword);
			
			ResultSet rs=ps.executeQuery();
			while(rs.next())
			{
				f=true;
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
    	   return f;
       }
       
       
     //user change password method start
       //change password
       public boolean changePassword(int userid,String newPassword)
       {
    	   boolean f=false;
    	   try {
			String sql="update user_dtls set password=? where id=?";
			PreparedStatement ps=conn.prepareStatement(sql);
			ps.setString(1, newPassword);
			ps.setInt(2, userid);
			
			
			int i=ps.executeUpdate();
			if(i==1) {
				f=true;
			}
			
		} catch (Exception e) {
			e.printStackTrace();
		}
    	   return f;
       }
       
}
