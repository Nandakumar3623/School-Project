<%-- 
    Document   : deleterecord
    Created on : 13 Sept 2025, 12:00:14 pm
    Author     : DELL
--%>

<%@page contentType="text/html" pageEncoding="UTF-8" import="java.sql.*"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
    </head>
    <body>
        <%
             int rollno = Integer.parseInt(request.getParameter("rollno"));
             
try
            {        
Class.forName("com.mysql.cj.jdbc.Driver");
Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/mydatabase","root","pass@123");
String query="delete from studentpage where rollno=" +rollno;
PreparedStatement ps = con.prepareStatement(query);     
ps.executeUpdate();
ps.close();
con.close();

out.println("<!DOCTYPE html>");
out.println("<html>");
out.println("<head>");
out.println("<title>Delete</title>");
out.println("<style>");
out.println("  body {");
out.println("    display: flex;");
out.println("    justify-content: center;");
out.println("    align-items: center;");
out.println("    height: 100vh;");
out.println("    margin: 0;");
out.println("    background-color: #f2f2f2;");
out.println("    font-family: Arial, sans-serif;");
out.println("  }");
out.println("  .box {");
out.println("    background-color: white;");
out.println("    padding: 30px 50px;");
out.println("    border: 2px solid #ccc;");
out.println("    border-radius: 10px;");
out.println("    text-align: center;");
out.println("  }");
out.println("</style>");
out.println("</head>");
out.println("<body>");
out.println("<div class='box'>");
out.println("<h2>✅ Record Deleted Successfully</h2>");
out.println("<p>Roll No: " + rollno + "</p>");
out.println("</div>");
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
