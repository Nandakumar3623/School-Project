<%-- 
    Document   : viewmarks
    Created on : 27 Sept 2025, 7:00:11 pm
    Author     : DELL
--%>

<%@page contentType="text/html" pageEncoding="UTF-8" import="java.sql.*"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Result</title>
    </head>
    <body>
        <%
            
           int rollno=Integer.parseInt(request.getParameter("rollno"));
            
                try
    {        
Class.forName("com.mysql.cj.jdbc.Driver");
Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/mydatabase","root","pass@123");
String query= "Select s.rollno,s.stdname,s.dob,s.std,m.tamil,m.english,m.maths,m.science,m.socialscience,m.total,m.percentage from studentpage s join studentmark m on s.rollno = m.rollno where s.rollno = ?";
PreparedStatement ps=con.prepareStatement(query);    
ps.setInt(1,rollno);
ResultSet rs = ps.executeQuery();

if(rs.next())

{
            
 %>
 
 <h2>✅ Student Result </h2>
                <table border="1" cellpadding="5">
                <tr><td>Roll No</td><td><%= rs.getInt("rollno") %></td></tr>
                <tr><td>Name</td><td><%= rs.getString("stdname") %></td></tr>
                <tr><td>Date of Birth</td><td><%= rs.getDate("dob") %></td></tr>
                <tr><td>Class</td><td><%= rs.getString("std") %></td></tr>
                <tr><td>Tamil</td><td><%= rs.getString("tamil") %></td></tr>
                <tr><td>English</td><td><%= rs.getString("english") %></td></tr>
                <tr><td>Maths</td><td><%= rs.getString("maths") %></td></tr>
                <tr><td>Science</td><td><%= rs.getString("science") %></td></tr>
                <tr><td>Social Science</td><td><%= rs.getString("socialscience") %></td></tr>
                <tr><td>Total</td><td><%= rs.getString("total") %></td></tr>
                <tr><td>Percentage</td><td><%= rs.getString("percentage") %></td></tr>
                
            </table>
        
        <%
            }
            else    
            {   
        %>
            <h2>❌ No student found with Roll No: <%= rollno %></h2>
        
         <%   
            }
            rs.close();
            con.close();
            }   
    
      catch(ClassNotFoundException ex)
        {
            System.out.println(ex.getMessage()+" error");
        }
        catch(SQLException ex)
        {
            System.out.println(ex.getMessage()+" SQL error");
        }    
            
            
            %>
    </body>
</html>
