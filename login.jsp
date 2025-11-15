<%-- 
    Document   : login
    Created on : 10 Oct 2025, 7:42:33 pm
    Author     : DELL
--%>

<%@page contentType="text/html" pageEncoding="UTF-8" import="java.sql.*"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>login</title>
    </head>
    <body>
        <%
            String username=request.getParameter("username");
            String password=request.getParameter("password");
            
            try
            {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/mydatabase","root","pass@123");
            PreparedStatement ps=con.prepareStatement("select * from signup where username=? and password=?");
            ps.setString(1,username);
            ps.setString(2,password);
            ResultSet rs=ps.executeQuery();
            
            if (rs.next()) 
            {
                response.sendRedirect("records.html");
            } 
            else 
            {
                out.println("Invalid username or password!");
            }
            con.close();
            }
catch(ClassNotFoundException ex)
{
out.println(ex.getMessage()+"error");
}

catch(SQLException ex)
{
out.println(ex.getMessage()+"error");
}
            
            %>
    </body>
</html>
