<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Survey Results - Thank You!</title>
    <link rel="stylesheet" href="styles/main.css">
    <link rel="icon" type="image/x-icon" href="images/murachlogo.jpg">
</head>
<body>
    <div class="results-container">
        <h1>Thank You!</h1>
        <p style="text-align: center; font-size: 1.2em; color: #4a5568; margin-bottom: 1.5em;">
            Thanks for taking our survey! Here is the information you provided:
        </p>

        <table>
            <tr>
                <td><strong>Email:</strong></td>
                <td>${user.email}</td>
            </tr>
            <tr>
                <td><strong>First Name:</strong></td>
                <td>${user.firstName}</td>
            </tr>
            <tr>
                <td><strong>Last Name:</strong></td>
                <td>${user.lastName}</td>
            </tr>
            <tr>
                <td><strong>Heard From:</strong></td>
                <td>
                    <c:choose>
                        <c:when test="${user.heardFrom eq 'Search Engine'}">Search engine</c:when>
                        <c:when test="${user.heardFrom eq 'Friend'}">Word of mouth</c:when>
                        <c:when test="${user.heardFrom eq 'Other'}">Other sources</c:when>
                        <c:otherwise>Not specified</c:otherwise>
                    </c:choose>
                </td>
            </tr>
            <tr>
                <td><strong>Newsletter:</strong></td>
                <td>
                    <c:choose>
                        <c:when test="${user.wantsUpdates eq 'Yes'}">Yes, subscribed!</c:when>
                        <c:otherwise>No, not subscribed</c:otherwise>
                    </c:choose>
                </td>
            </tr>

            <c:if test="${user.wantsUpdates eq 'Yes'}">
                <tr>
                    <td><strong>Contact Via:</strong></td>
                    <td>
                        <c:choose>
                            <c:when test="${user.contactVia eq 'Email'}">Email only</c:when>
                            <c:when test="${user.contactVia eq 'Postal Mail'}">Postal mail only</c:when>
                            <c:otherwise>Email or Postal mail</c:otherwise>
                        </c:choose>
                    </td>
                </tr>
            </c:if>
        </table>
        
        <div style="text-align: center; margin-top: 30px;">
            <a href="index.html" 
               style="display: inline-block; padding: 12px 30px; 
                      background: linear-gradient(45deg, #667eea, #764ba2); 
                      color: white; text-decoration: none; border-radius: 25px;
                      font-weight: 600; transition: transform 0.3s ease;"
               onmouseover="this.style.transform='translateY(-2px)'"
               onmouseout="this.style.transform='translateY(0)'">
                Take Another Survey
            </a>
        </div>
    </div>
</body>
</html>
