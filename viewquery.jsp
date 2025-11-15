<%-- 
    Document   : viewquery
    Created on : 4 Nov 2025, 6:56:47 pm
    Author     : Nandakumar Dhanaraj
--%>

<%@page contentType="text/html" pageEncoding="UTF-8" import="java.sql.*"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>View Query</title>
    </head>
    <body>
        
        <%
              try
    {        
Class.forName("com.mysql.cj.jdbc.Driver");
Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/mydatabase","root","pass@123");
String query= "select * from form";
PreparedStatement ps=con.prepareStatement(query);    
ResultSet rs = ps.executeQuery();
    %>   
   <h2>✅ Queries Received</h2>
   
    <table border="2" cellpadding="5">
        <tr>
            <th>Full Name</th>
            <th>Mail ID</th>
            <th>Mobile No</th>
            <th>Title</th>
            <th>Query Details</th>
        </tr>

        <%
            while (rs.next()) 
            {
        %>
        <tr>
            <td><%= rs.getString("fullname") %></td>
            <td><%= rs.getString("mail") %></td>
            <td><%= rs.getString("mobile") %></td>
            <td><%= rs.getString("title") %></td>
            <td><%= rs.getString("details") %></td>
            
        </tr>
        
        <%
            }

            rs.close();
            ps.close();
            con.close();
        } catch (ClassNotFoundException ex) {
            out.println("Error: " + ex.getMessage() );
        } catch (SQLException ex) {
            out.println("Error: " + ex.getMessage() );
        }
        %>
       
    </table><br>
 <button onclick="window.print()">Print</button>
      
    </body>
</html>
