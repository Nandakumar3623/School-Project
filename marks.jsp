<%-- 
    Document   : marks
    Created on : 20 Sept 2025, 11:52:03 am
    Author     : DELL
--%>

<%@page contentType="text/html" pageEncoding="UTF-8" import="java.sql.*"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Marks</title>
    <style>
        
        table
        {
            margin-left: auto;
            margin-right: auto;
        }
        
        body
        {
            margin-top: 100px;
        }
        
        </style>
</head>
<body>
    
    
    <%
        try {
            int rollno = Integer.parseInt(request.getParameter("rollno"));
            int tamil = Integer.parseInt(request.getParameter("tamil"));
            int english = Integer.parseInt(request.getParameter("english"));
            int maths = Integer.parseInt(request.getParameter("maths"));
            int science = Integer.parseInt(request.getParameter("science"));
            int socialscience = Integer.parseInt(request.getParameter("socialscience"));

            int total = tamil + english + maths + science + socialscience;
            double percentage = total / 5.0;
            
            String result;
            if(tamil>=35 && english>=35 && maths>=35 && science>=35 && socialscience>=35)
            {
            result = "pass";
            }
            else
            {
            result="Fail";
            }
                

            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/mydatabase","root","pass@123");
            String query = "INSERT INTO studentmark(rollno,tamil,english,maths,science,socialscience,total,percentage) VALUES(?,?,?,?,?,?,?,?)";
            PreparedStatement ps = con.prepareStatement(query);
            ps.setInt(1, rollno);
            ps.setInt(2, tamil);
            ps.setInt(3, english);
            ps.setInt(4, maths);
            ps.setInt(5, science);
            ps.setInt(6, socialscience);
            ps.setInt(7, total);
            ps.setDouble(8, percentage);
            ps.executeUpdate();
            ps.close();
            con.close();
    %>
            <table border="1" cellpadding="8" cellspacing="0">
    <tr>
        <th colspan="2">Marks Saved Successfully!</th>
    </tr>
    <tr>
        <td>Total Marks</td>
        <td><%= total %></td>
    </tr>
    <tr>
        <td>Percentage</td>
        <td><%= String.format("%.2f", percentage) %>%</td>
    </tr>
    <tr>
        <td><b>Result</b></td>
        <td><%= result %></td>
    </tr>
</table>
    <%
        } catch(Exception ex) 
        {
            out.println("Error: " + ex.getMessage());
        }
    %>
</body>
</html>
