package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.entity.Doctor;

public class DoctorDao {

	  private Connection conn;

	public DoctorDao(Connection conn) {
		super();
		this.conn = conn;
	}
	  
	   //doctor register method start
	    public boolean registerDoctor(Doctor d)
	    {
	    	boolean f=false;
	    	try {
				
	    		String sql="insert into doctor(full_Name, dob, qualification, specialist, email, phone, password)values(?,?,?,?,?,?,?)";
	    		PreparedStatement ps=conn.prepareStatement(sql);
	    		ps.setString(1,d.getFullName());
	    		ps.setString(2, d.getDob());
	    		ps.setString(3, d.getQualification());
	    		ps.setString(4, d.getSpecialist());
	    		ps.setString(5, d.getEmail());
	    		ps.setString(6, d.getPhone());
	    		ps.setString(7, d.getPassword());
	    		
	    		int i=ps.executeUpdate();
	    		if(i==1)
	    		{
	    			f=true;
	    		}
			} catch (Exception e) {
				e.printStackTrace();
			}
	    	return f;
	    }
	  //doctor register method end
	    
	    
	       //view all doctor method start
	    public List<Doctor> getAllDoctor()
	    {
	    	List<Doctor> list=new ArrayList<Doctor>();
	    	Doctor d=null;
	    try {
	    	String sql="select * from doctor order by id desc";
	    	PreparedStatement ps=conn.prepareStatement(sql);
	    	
	    	ResultSet rs=ps.executeQuery();
	    			while(rs.next())
	    			{
	    				d=new Doctor();
	    				d.setId(rs.getInt(1));
	    				d.setFullName(rs.getString(2));
	    				d.setDob(rs.getString(3));
	    				d.setQualification(rs.getString(4));
	    				d.setSpecialist(rs.getString(5));
	    				d.setEmail(rs.getString(6));
	    				d.setPhone(rs.getString(7));
	    				d.setPassword(rs.getString(8));
	    				list.add(d);
	    			}
			
		} catch (Exception e) {
			e.printStackTrace();
		}
	    return list;
	    }
	    //view all doctor method end
	    
	    //find all doctor by id method start
	    public Doctor getDoctorById(int id)
	    {
	    	
	    	Doctor d=null;
	    try {
	    	String sql="select * from doctor where id=?";
	    	PreparedStatement ps=conn.prepareStatement(sql);
	    	ps.setInt(1, id);
	    	ResultSet rs=ps.executeQuery();
	    			while(rs.next())
	    			{
	    				d=new Doctor();
	    				d.setId(rs.getInt(1));
	    				d.setFullName(rs.getString(2));
	    				d.setDob(rs.getString(3));
	    				d.setQualification(rs.getString(4));
	    				d.setSpecialist(rs.getString(5));
	    				d.setEmail(rs.getString(6));
	    				d.setPhone(rs.getString(7));
	    				d.setPassword(rs.getString(8));
	    				
	    			}
			
		} catch (Exception e) {
			e.printStackTrace();
		}
	    return d;
	    }
	    //find all doctor by id method end
	    
	    
	    //Doctor update method Start
	    public boolean updateDoctor(Doctor d)
	    {
	    	boolean f=false;
	    	try {
				
	    		String sql="update doctor set full_Name=?, dob=?, qualification=?, specialist=?, email=?, phone=?, password=? where id=?";
	    		PreparedStatement ps=conn.prepareStatement(sql);
	    		ps.setString(1,d.getFullName());
	    		ps.setString(2, d.getDob());
	    		ps.setString(3, d.getQualification());
	    		ps.setString(4, d.getSpecialist());
	    		ps.setString(5, d.getEmail());
	    		ps.setString(6, d.getPhone());
	    		ps.setString(7, d.getPassword());
	    		ps.setInt(8, d.getId());
	    		int i=ps.executeUpdate();
	    		if(i==1)
	    		{
	    			f=true;
	    		}
			} catch (Exception e) {
				e.printStackTrace();
			}
	    	return f;
	    }
	    //Doctor update method end
	     
	    
	     //Doctor delete method Start
	    public boolean deleteDoctor(int id)
	    {
	    	boolean f=false;
	    	try {
	    		String sql= "delete from doctor where id=?";
	    		PreparedStatement ps=conn.prepareStatement(sql);
	    		ps.setInt(1, id);
	    		
	    		int i= ps.executeUpdate();
	    		if (i==1) {
	    			f=true;
	    		}
				
			} catch (Exception e) {
				e.printStackTrace();
			}
	    	return f;
	    }
	    //Doctor delete method end
	    
	    
	    
	      //Doctor Login method start
	     public Doctor login(String email,String password)
	     {
	    	 
	    	 Doctor d=null;
	    	 try {
	    		 String sql="select * from doctor where email=? and password=?";
	    		 PreparedStatement ps=conn.prepareStatement(sql);
	    		 ps.setString(1, email);
	    		 ps.setString(2, password);
	    		 
	    		 ResultSet rs=ps.executeQuery();
	    		 while(rs.next())
	    		 {
	    			    d=new Doctor();
	    				d.setId(rs.getInt(1));
	    				d.setFullName(rs.getString(2));
	    				d.setDob(rs.getString(3));
	    				d.setQualification(rs.getString(4));
	    				d.setSpecialist(rs.getString(5));
	    				d.setEmail(rs.getString(6));
	    				d.setPhone(rs.getString(7));
	    				d.setPassword(rs.getString(8));
	    		 }
				
			} catch (Exception e) {
				e.printStackTrace();
			}
	    	 return d;
	     }
	      //Doctor Login method end
	     
	     
	     
	     //count all doctor method start
	     public int countDoctor() {
	    	 int i=0;
	    	 try {
	    		 String sql="select * from doctor";
	    		 PreparedStatement ps=conn.prepareStatement(sql);
	    		 ResultSet rs=ps.executeQuery();
	    		 while(rs.next())
	    		 {
	    			 i++;
	    		 }
				
			} catch (Exception e) {
				e.printStackTrace();
			}
	    	 return i;
	     }
	     
	   //count all doctor method end
	     
	     
	     
	     //count all Appointment method start
	     public int countAppointment() {
	    	 int i=0;
	    	 try {
	    		 String sql="select * from appointment";
	    		 PreparedStatement ps=conn.prepareStatement(sql);
	    		 ResultSet rs=ps.executeQuery();
	    		 while(rs.next())
	    		 {
	    			 i++;
	    		 }
				
			} catch (Exception e) {
				e.printStackTrace();
			}
	    	 return i;
	     }
	     
	   //count all Appointment method end
	     
	     
	     
	     //count all user method start
	     public int countUser() {
	    	 int i=0;
	    	 try {
	    		 String sql="select * from user_dtls";
	    		 PreparedStatement ps=conn.prepareStatement(sql);
	    		 ResultSet rs=ps.executeQuery();
	    		 while(rs.next())
	    		 {
	    			 i++;
	    		 }
				
			} catch (Exception e) {
				e.printStackTrace();
			}
	    	 return i;
	     }
	     
	   //count all user method end
	    
	     
	     //count all Specialist method start
	     public int countSpecialist() {
	    	 int i=0;
	    	 try {
	    		 String sql="select * from specialist";
	    		 PreparedStatement ps=conn.prepareStatement(sql);
	    		 ResultSet rs=ps.executeQuery();
	    		 while(rs.next())
	    		 {
	    			 i++;
	    		 }
				
			} catch (Exception e) {
				e.printStackTrace();
			}
	    	 return i;
	     }
	     
	   //count all Specialist method end
	     
	     
	   //count Appointment by doctor ID method start
	     public int countAppointmentByDoctorId(int did) {
	    	 int i=0;
	    	 try {
	    		 String sql="select * from appointment where doctor_id=?";
	    		 PreparedStatement ps=conn.prepareStatement(sql);
	    		 ps.setInt(1, did);
	    		 ResultSet rs=ps.executeQuery();
	    		 while(rs.next())
	    		 {
	    			 i++;
	    		 }
				
			} catch (Exception e) {
				e.printStackTrace();
			}
	    	 return i;
	     }
	     
	   //count Appointment by doctor Id method end
	     
	     
	     //Doctor find old password method start
	     //old password
	       public boolean checkOldPassword(int userid,String oldPassword)
	       {
	    	   boolean f=false;
	    	   try {
				String sql="select * from doctor where id=? and password=?";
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
	       
	       
	     //Doctor change password method start
	       //change password
	       public boolean changePassword(int userid,String newPassword)
	       {
	    	   boolean f=false;
	    	   try {
				String sql="update doctor set password=? where id=?";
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
	       
	     //Doctor profile update method Start
		    public boolean editDoctorProfile(Doctor d)
		    {
		    	boolean f=false;
		    	try {
					
		    		String sql="update doctor set full_Name=?, dob=?, qualification=?, specialist=?, email=?, phone=?, where id=?";
		    		PreparedStatement ps=conn.prepareStatement(sql);
		    		ps.setString(1,d.getFullName());
		    		ps.setString(2, d.getDob());
		    		ps.setString(3, d.getQualification());
		    		ps.setString(4, d.getSpecialist());
		    		ps.setString(5, d.getEmail());
		    		ps.setString(6, d.getPhone());
		    		ps.setInt(7, d.getId());
		    		int i=ps.executeUpdate();
		    		if(i==1)
		    		{
		    			f=true;
		    		}
				} catch (Exception e) {
					e.printStackTrace();
				}
		    	return f;
		    }
		    //Doctor profile update method end
	       
}
