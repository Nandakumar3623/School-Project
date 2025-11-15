<%-- 
    Document   : pageone
    Created on : 9 Sept 2025, 6:56:55â¯pm
    Author     : DELL
--%>

<%@page contentType="text/html" pageEncoding="UTF-8" import="java.sql.*"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Insert Records</title>
    </head>
    <body>
        <%
int rollno = Integer.parseInt(request.getParameter("rollno"));
String stdname = request.getParameter("stdname");
String dobStr = request.getParameter("dob"); 
java.sql.Date dob = java.sql.Date.valueOf(dobStr); 
String gender = request.getParameter("gender");
String nationality = request.getParameter("nationality");
String religion = request.getParameter("religion");
String bloodgroup = request.getParameter("bloodgroup");
String identitymark = request.getParameter("identitymark");
String presentaddress = request.getParameter("presentaddress");
String permanentaddress = request.getParameter("permanentaddress");
String fathername = request.getParameter("fathername");
String mothername = request.getParameter("mothername");
String fatheroccupation = request.getParameter("fatheroccupation");
String motheroccupation = request.getParameter("motheroccupation");
int fatherincome = Integer.parseInt(request.getParameter("fatherincome"));
int motherincome = Integer.parseInt(request.getParameter("motherincome"));
String parentnumber = request.getParameter("parentnumber");
String parentmail = request.getParameter("parentmail");
String guardianname = request.getParameter("guardianname");
String guardiannumber = request.getParameter("guardiannumber");
int admissionno = Integer.parseInt(request.getParameter("admissionno"));
String doaStr = request.getParameter("doa"); 
java.sql.Date doa = java.sql.Date.valueOf(doaStr); 
String std = request.getParameter("std");
String mothertongue = request.getParameter("mothertongue");
String prevschool = request.getParameter("prevschool");
String moi = request.getParameter("moi");
String sports = request.getParameter("sports");
String medicals = request.getParameter("medicals");



try
            {        
Class.forName("com.mysql.cj.jdbc.Driver");
Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/mydatabase","root","pass@123");
String query="INSERT INTO studentpage(rollno,stdname,dob,gender,nationality,religion,bloodgroup,identitymark,presentaddress,permanentaddress,fathername,mothername,fatheroccupation,motheroccupation,fatherincome,motherincome,parentnumber,parentmail,guardianname,guardiannumber,admissionno,doa,std,mothertongue,prevschool,moi,sports,medicals)VALUES (?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?)";
PreparedStatement ps = con.prepareStatement(query);     
ps.setInt(1,rollno);
ps.setString(2,stdname);
ps.setDate(3,dob);
ps.setString(4,gender);
ps.setString(5,nationality);
ps.setString(6,religion);
ps.setString(7,bloodgroup);
ps.setString(8,identitymark);
ps.setString(9,presentaddress);
ps.setString(10,permanentaddress);
ps.setString(11,fathername);
ps.setString(12,mothername);
ps.setString(13,fatheroccupation);
ps.setString(14,motheroccupation);
ps.setInt(15,fatherincome);
ps.setInt(16,motherincome);
ps.setString(17,parentnumber);
ps.setString(18,parentmail);
ps.setString(19,guardianname);
ps.setString(20,guardiannumber);
ps.setInt(21,admissionno);
ps.setDate(22,doa);
ps.setString(23,std);
ps.setString(24,mothertongue);
ps.setString(25,prevschool);
ps.setString(26,moi);
ps.setString(27,sports);
ps.setString(28,medicals);

ps.executeUpdate();
ps.close();
con.close();


            out.println("<!DOCTYPE html>");
            out.println("<html><head><title>Insert</title></head><body>");
            out.println("<h2>✅ Record Inserted Successfully</h2>");
            out.println("<table border='1' cellpadding='5'>");
            out.println("<tr><td>Roll No</td><td>" +rollno + "</td></tr>");
            out.println("<tr><td>Name</td><td>" +stdname + "</td></tr>");
            out.println("<tr><td>Date of Birth</td><td>" +dob + "</td></tr>");
            out.println("<tr><td>Gender</td><td>" +gender + "</td></tr>");
            out.println("<tr><td>Nationality</td><td>" +nationality + "</td></tr>");
            out.println("<tr><td>Religion</td><td>" +religion + "</td></tr>");
            out.println("<tr><td>Blood Group</td><td>" +bloodgroup + "</td></tr>");
            out.println("<tr><td>Identity Mark</td><td>" +identitymark + "</td></tr>");
            out.println("<tr><td>Present Address</td><td>" +presentaddress + "</td></tr>");
            out.println("<tr><td>Permanent Address</td><td>" +permanentaddress + "</td></tr>");
            out.println("<tr><td>Father Name</td><td>" +fathername + "</td></tr>");
            out.println("<tr><td>Mother Name</td><td>" +mothername + "</td></tr>");
            out.println("<tr><td>Father Occupation</td><td>" +fatheroccupation + "</td></tr>");
            out.println("<tr><td>Mother Occupation</td><td>" +motheroccupation + "</td></tr>");
            out.println("<tr><td>Father Income</td><td>" +fatherincome + "</td></tr>");
            out.println("<tr><td>Mother Income</td><td>" +motherincome + "</td></tr>");
            out.println("<tr><td>Parent Number</td><td>" +parentnumber + "</td></tr>");
            out.println("<tr><td>Parent Mail</td><td>" +parentmail + "</td></tr>");
            out.println("<tr><td>Guardian Name</td><td>" +guardianname + "</td></tr>");
            out.println("<tr><td>Guardian Number</td><td>" +guardiannumber + "</td></tr>");
            out.println("<tr><td>Admission Number</td><td>" +admissionno + "</td></tr>");
            out.println("<tr><td>Date of Admission</td><td>" +doa + "</td></tr>");
            out.println("<tr><td>Class</td><td>" +std + "</td></tr>");
            out.println("<tr><td>Mother Tongue</td><td>" +mothertongue + "</td></tr>");
            out.println("<tr><td>Previous School</td><td>" +prevschool + "</td></tr>");
            out.println("<tr><td>Medium of Instruction </td><td>" +moi + "</td></tr>");
            out.println("<tr><td>Co-curricular Activities</td><td>" +sports + "</td></tr>");
            out.println("<tr><td>Health information's</td><td>" +medicals + "</td></tr>");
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
