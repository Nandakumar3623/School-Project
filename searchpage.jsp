<%-- 
    Document   : searchshowpage
    Created on : 14 Sept 2025, 10:24:45 am
    Author     : DELL
--%>

<%@page contentType="text/html" pageEncoding="UTF-8" import="java.sql.*"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>search</title>
    </head>
    <body>
        <%
           int rollno = Integer.parseInt(request.getParameter("rollno"));

    try
    {        
Class.forName("com.mysql.cj.jdbc.Driver");
Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/mydatabase","root","pass@123");
String query= "select * from studentpage where rollno = ?";
PreparedStatement ps=con.prepareStatement(query);    
ps.setInt(1,rollno);
ResultSet rs = ps.executeQuery();

if(rs.next())

{
      %>      
               <h2>✅ Student Record Found</h2>
                <table border="1" cellpadding="5">
                <tr><td>Roll No</td><td><%= rs.getInt("rollno") %></td></tr>
                <tr><td>Name</td><td><%= rs.getString("stdname") %></td></tr>
                <tr><td>Date of Birth</td><td><%= rs.getDate("dob") %></td></tr>
                <tr><td>Gender</td><td><%= rs.getString("gender") %></td></tr>
                <tr><td>Nationality</td><td><%= rs.getString("nationality") %></td></tr>
                <tr><td>Religion</td><td><%= rs.getString("religion") %></td></tr>
                <tr><td>Blood Group</td><td><%= rs.getString("bloodgroup") %></td></tr>
                <tr><td>Identity Mark</td><td><%= rs.getString("identitymark") %></td></tr>
                <tr><td>Present Address</td><td><%= rs.getString("presentaddress") %></td></tr>
                <tr><td>Permanent Address</td><td><%= rs.getString("permanentaddress") %></td></tr>
                <tr><td>Father Name</td><td><%= rs.getString("fathername") %></td></tr>
                <tr><td>Mother Name</td><td><%= rs.getString("mothername") %></td></tr>
                <tr><td>Father Occupation</td><td><%= rs.getString("fatheroccupation") %></td></tr>
                <tr><td>Mother Occupation</td><td><%= rs.getString("motheroccupation") %></td></tr>
                <tr><td>Father Income</td><td><%= rs.getInt("fatherincome") %></td></tr>
                <tr><td>Mother Income</td><td><%= rs.getInt("motherincome") %></td></tr>
                <tr><td>Parent Number</td><td><%= rs.getString("parentnumber") %></td></tr>
                <tr><td>Parent Mail</td><td><%= rs.getString("parentmail") %></td></tr>
                <tr><td>Guardian Name</td><td><%= rs.getString("guardianname") %></td></tr>
                <tr><td>Guardian Number</td><td><%= rs.getString("guardiannumber") %></td></tr>
                <tr><td>Admission Number</td><td><%= rs.getInt("admissionno") %></td></tr>
                <tr><td>Date of Admission</td><td><%= rs.getDate("doa") %></td></tr>
                <tr><td>Class</td><td><%= rs.getString("std") %></td></tr>
                <tr><td>Mother Tongue</td><td><%= rs.getString("mothertongue") %></td></tr>
                <tr><td>Previous School</td><td><%= rs.getString("prevschool") %></td></tr>
                <tr><td>Medium of Instruction</td><td><%= rs.getString("moi") %></td></tr>
                <tr><td>Co-curricular Activities</td><td><%= rs.getString("sports") %></td></tr>
                <tr><td>Health Information</td><td><%= rs.getString("medicals") %></td></tr>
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
