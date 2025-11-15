<%-- 
    Document   : updatepage
    Created on : 19 Sept 2025, 6:09:06 pm
    Author     : DELL
--%>

<%@page contentType="text/html" pageEncoding="UTF-8" import="java.sql.*"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Update</title>
    </head>
    <body>
        <%
        
int rollno = Integer.parseInt(request.getParameter("rollno"));
String religion = request.getParameter("religion");
String identitymark = request.getParameter("identitymark");
String presentaddress = request.getParameter("presentaddress");
String permanentaddress = request.getParameter("permanentaddress");
String fatheroccupation = request.getParameter("fatheroccupation");
String motheroccupation = request.getParameter("motheroccupation");
int fatherincome = Integer.parseInt(request.getParameter("fatherincome"));
int motherincome = Integer.parseInt(request.getParameter("motherincome"));
String parentnumber = request.getParameter("parentnumber");
String parentmail = request.getParameter("parentmail");
String guardianname = request.getParameter("guardianname");
String guardiannumber = request.getParameter("guardiannumber");
String sports = request.getParameter("sports");
String medicals = request.getParameter("medicals");
        try {
            
           
Class.forName("com.mysql.cj.jdbc.Driver");
Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/mydatabase","root","pass@123");
String query = "UPDATE studentpage SET religion = ?, identitymark = ?, presentaddress = ?, permanentaddress = ?,fatheroccupation = ?, motheroccupation = ?, fatherincome = ?, motherincome = ?, parentnumber = ?,parentmail = ?, guardianname = ?, guardiannumber = ?, sports = ?, medicals = ? WHERE rollno = ?";
PreparedStatement ps = con.prepareStatement(query);
    
    ps.setString(1, religion);
    ps.setString(2, identitymark);
    ps.setString(3, presentaddress);
    ps.setString(4, permanentaddress);
    ps.setString(5, fatheroccupation);
    ps.setString(6, motheroccupation);
    ps.setInt(7, fatherincome);
    ps.setInt(8, motherincome);
    ps.setString(9, parentnumber);
    ps.setString(10, parentmail);
    ps.setString(11, guardianname);
    ps.setString(12, guardiannumber);
    ps.setString(13, sports);
    ps.setString(14, medicals);
    ps.setInt(15, rollno);
    ps.executeUpdate();
    con.close();
             
out.println("<h1>Student Record Updated Successfully</h1>");
out.println("<table border='1' cellpadding='10' cellspacing='0'>");
out.println("<tr><td>Roll No</td><td>" + rollno + "</td></tr>");
out.println("<tr><td>Religion</td><td>" + religion + "</td></tr>");
out.println("<tr><td>Identity Mark</td><td>" + identitymark + "</td></tr>");
out.println("<tr><td>Present Address</td><td>" + presentaddress + "</td></tr>");
out.println("<tr><td>Permanent Address</td><td>" + permanentaddress + "</td></tr>");
out.println("<tr><td>Father's Occupation</td><td>" + fatheroccupation + "</td></tr>");
out.println("<tr><td>Mother's Occupation</td><td>" + motheroccupation + "</td></tr>");
out.println("<tr><td>Father's Income</td><td>" + fatherincome + "</td></tr>");
out.println("<tr><td>Mother's Income</td><td>" + motherincome + "</td></tr>");
out.println("<tr><td>Parent's Phone Number</td><td>" + parentnumber + "</td></tr>");
out.println("<tr><td>Parent's Email</td><td>" + parentmail + "</td></tr>");
out.println("<tr><td>Guardian's Name</td><td>" + guardianname + "</td></tr>");
out.println("<tr><td>Guardian's Phone Number</td><td>" + guardiannumber + "</td></tr>");
out.println("<tr><td>Sports</td><td>" + sports + "</td></tr>");
out.println("<tr><td>Medicals</td><td>" + medicals + "</td></tr>");
out.println("</table>");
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
