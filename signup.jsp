<%-- 
    Document   : signup
    Created on : 12 Nov 2025, 7:24:13 pm
    Author     : Nandakumar Dhanaraj
--%>

<%@page contentType="text/html" pageEncoding="UTF-8" import="java.sql.*"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Signup</title>
    </head>
    <body>
        <%
        String username=request.getParameter("username");
        String password=request.getParameter("password");
        String mail=request.getParameter("mail");
        
        try
        {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/mydatabase","root","pass@123");
        String query="INSERT INTO signup(username,password,mail) values(?,?,?)";
        PreparedStatement ps = con.prepareStatement(query); 
        ps.setString(1,username);
        ps.setString(2,password);
        ps.setString(3,mail);
        ps.executeUpdate();
        ps.close();
        con.close();
        
        
            out.println("<!DOCTYPE html>");
            out.println("<html><head><title>Signup</title></head><body>");
            out.println("<h2>✅ Record Inserted Successfully</h2>");
            out.println("<table border='1' cellpadding='5'>");
 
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
