<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admission Success</title>
<style>
    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    }
    
    body {
        background: linear-gradient(135deg, #6a11cb 0%, #2575fc 100%);
        min-height: 100vh;
        display: flex;
        flex-direction: column;
        color: #333;
    }
    
    header {
        background-color: rgba(255, 255, 255, 0.95);
        padding: 20px 0;
        box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
    }
    
    .header-content {
        max-width: 800px;
        margin: 0 auto;
        padding: 0 20px;
        display: flex;
        align-items: center;
        justify-content: center;
    }
    
    .logo {
        height: 50px;
        margin-right: 15px;
    }
    
    h1 {
        color: #2575fc;
        font-size: 28px;
    }
    
    main {
        flex: 1;
        display: flex;
        justify-content: center;
        align-items: center;
        padding: 20px;
    }
    
    .container {
        background-color: white;
        border-radius: 15px;
        box-shadow: 0 10px 30px rgba(0, 0, 0, 0.2);
        width: 100%;
        max-width: 800px;
        overflow: hidden;
    }
    
    .result-header {
        background-color: #2575fc;
        color: white;
        padding: 20px;
        text-align: center;
    }
    
    .result-header h2 {
        font-size: 24px;
        margin-bottom: 5px;
    }
    
    .result-header p {
        opacity: 0.9;
        font-size: 14px;
    }
    
    .student-info {
        padding: 30px;
    }
    
    .info-card {
        background-color: #f9f9f9;
        border-radius: 10px;
        padding: 25px;
        margin-bottom: 20px;
        border-left: 5px solid #2575fc;
    }
    
    .info-row {
        display: flex;
        margin-bottom: 15px;
        border-bottom: 1px solid #eee;
        padding-bottom: 15px;
    }
    
    .info-row:last-child {
        margin-bottom: 0;
        border-bottom: none;
        padding-bottom: 0;
    }
    
    .info-label {
        font-weight: bold;
        width: 180px;
        color: #555;
    }
    
    .info-value {
        flex: 1;
        font-size: 18px;
    }
    
    .result-message {
        padding: 20px 30px;
        text-align: center;
    }
    
    .success {
        background-color: rgba(76, 175, 80, 0.1);
        border-top: 1px solid rgba(76, 175, 80, 0.3);
    }
    
    .failure {
        background-color: rgba(244, 67, 54, 0.1);
        border-top: 1px solid rgba(244, 67, 54, 0.3);
    }
    
    .result-message b {
        font-size: 20px;
        display: inline-block;
        padding: 15px 25px;
        border-radius: 50px;
    }
    
    .success-message {
        color: #4CAF50;
        background-color: white;
        box-shadow: 0 4px 10px rgba(76, 175, 80, 0.2);
    }
    
    .failure-message {
        color: #F44336;
        background-color: white;
        box-shadow: 0 4px 10px rgba(244, 67, 54, 0.2);
    }
    
    footer {
        background-color: rgba(255, 255, 255, 0.95);
        padding: 15px;
        text-align: center;
        color: #666;
        font-size: 14px;
    }
    
    .grade-badge {
        display: inline-block;
        padding: 5px 15px;
        border-radius: 20px;
        font-weight: bold;
        color: white;
    }
    
    .grade-excellent {
        background-color: #4CAF50;
    }
    
    .grade-good {
        background-color: #2196F3;
    }
    
    .grade-average {
        background-color: #FF9800;
    }
    
    .grade-poor {
        background-color: #F44336;
    }
    
    @media (max-width: 600px) {
        .info-row {
            flex-direction: column;
        }
        
        .info-label {
            width: 100%;
            margin-bottom: 5px;
        }
        
        .info-value {
            font-size: 16px;
        }
    }
</style>
</head>
<body>
    <header>
        <div class="header-content">
            <svg class="logo" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="#2575fc">
                <path d="M12 3L1 9L12 15L21 10.09V17H23V9M5 13.18V17.18L12 21L19 17.18V13.18L12 17L5 13.18Z" />
            </svg>
            <h1>Admission Portal</h1>
        </div>
    </header>
    
    <main>
        <div class="container">
            <div class="result-header">
                <h2>Student Admission Result</h2>
                <p>Your admission status has been updated</p>
            </div>
            
            <div class="student-info">
                <div class="info-card">
                    <div class="info-row">
                        <div class="info-label">Name:</div>
                        <div class="info-value"><c:out value="${name}"/></div>
                    </div>
                    <div class="info-row">
                        <div class="info-label">Roll No:</div>
                        <div class="info-value"><c:out value="${rollNo}"/></div>
                    </div>
                    <div class="info-row">
                        <div class="info-label">Total Marks:</div>
                        <div class="info-value"><c:out value="${total}"/></div>
                    </div>
                    <div class="info-row">
                        <div class="info-label">Percentage:</div>
                        <div class="info-value"><c:out value="${percentage}"/>%</div>
                    </div>
                    <div class="info-row">
                        <div class="info-label">Grade:</div>
                        <div class="info-value">
                            <span class="grade-badge 
                                <c:choose>
                                    <c:when test="${grade == 'Excellent'}">grade-excellent</c:when>
                                    <c:when test="${grade == 'Good'}">grade-good</c:when>
                                    <c:when test="${grade == 'Average'}">grade-average</c:when>
                                    <c:otherwise>grade-poor</c:otherwise>
                                </c:choose>">
                                <c:out value="${grade}"/>
                            </span>
                        </div>
                    </div>
                </div>
            </div>
            
            <div class="result-message <c:choose><c:when test="${grade == 'Excellent'}">success</c:when><c:otherwise>failure</c:otherwise></c:choose>">
                <c:choose>
                    <c:when test="${grade == 'Excellent'}">
                        <b class="success-message">Congratulations! Outstanding Performance 🎉</b>
                    </c:when>
                    <c:otherwise>
                        <b class="failure-message">Please try again. Better luck next time.</b>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>
    </main>
    
    <footer>
        <p>&copy; 2023 Admission Portal. All rights reserved.</p>
    </footer>
</body>
</html>