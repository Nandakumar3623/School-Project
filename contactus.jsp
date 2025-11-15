<%-- 
    Document   : contactus
    Created on : 2 Nov 2025, 12:27:02 pm
    Author     : Nandakumar Dhanaraj
--%>

<%@page contentType="text/html" pageEncoding="UTF-8" import="java.sql.*"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Contact us</title>
    </head>
    <body>
        <% 
String fullname = request.getParameter("fullname");
String mail = request.getParameter("mail");
String mobile = request.getParameter("mobile");
String title = request.getParameter("title");
String details = request.getParameter("details");

try
            {        
Class.forName("com.mysql.cj.jdbc.Driver");
Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/mydatabase","root","pass@123");
String query="INSERT INTO form(fullname,mail,mobile,title,details)VALUES (?,?,?,?,?)";
PreparedStatement ps = con.prepareStatement(query);     

ps.setString(1,fullname);
ps.setString(2,mail);
ps.setString(3,mobile);
ps.setString(4,title);
ps.setString(5,details);
ps.executeUpdate();
ps.close();
con.close();


            out.println("<!DOCTYPE html>");
            out.println("<html><head><title>Contact Us</title></head><body>");
            out.println("<h2>✅ Submitted Successfully</h2>");
            out.println("<table border='1' cellpadding='5'>");
            out.println("<tr><td>Full Name</td><td>" +fullname + "</td></tr>");
            out.println("<tr><td>Mail ID</td><td>" +mail + "</td></tr>");
            out.println("<tr><td>Mobile No</td><td>" +mobile + "</td></tr>");
            out.println("<tr><td>Title</td><td>" +title + "</td></tr>");
            out.println("<tr><td>Query Details</td><td>" +details + "</td></tr>");
            out.println("</table>");
            out.println("</body>");
            out.println("</html>");
            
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
