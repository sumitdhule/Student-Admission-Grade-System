<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admission Form</title>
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
        max-width: 600px;
        overflow: hidden;
    }
    
    .form-header {
        background-color: #2575fc;
        color: white;
        padding: 20px;
        text-align: center;
    }
    
    .form-header h2 {
        font-size: 24px;
        margin-bottom: 5px;
    }
    
    .form-header p {
        opacity: 0.9;
        font-size: 14px;
    }
    
    .form-content {
        padding: 30px;
    }
    
    .form-group {
        margin-bottom: 20px;
    }
    
    label {
        display: block;
        margin-bottom: 8px;
        font-weight: 600;
        color: #555;
    }
    
    input[type="text"],
    input[type="number"] {
        width: 100%;
        padding: 12px 15px;
        border: 2px solid #e0e0e0;
        border-radius: 8px;
        font-size: 16px;
        transition: all 0.3s ease;
    }
    
    input[type="text"]:focus,
    input[type="number"]:focus {
        border-color: #2575fc;
        outline: none;
        box-shadow: 0 0 0 3px rgba(37, 117, 252, 0.1);
    }
    
    .form-row {
        display: flex;
        gap: 20px;
    }
    
    .form-row .form-group {
        flex: 1;
    }
    
    .submit-btn {
        background-color: #2575fc;
        color: white;
        border: none;
        padding: 12px 30px;
        font-size: 16px;
        font-weight: 600;
        border-radius: 8px;
        cursor: pointer;
        transition: all 0.3s ease;
        display: block;
        width: 100%;
        margin-top: 10px;
    }
    
    .submit-btn:hover {
        background-color: #1a5ad4;
        transform: translateY(-2px);
        box-shadow: 0 5px 15px rgba(37, 117, 252, 0.3);
    }
    
    .info-box {
        background-color: #f8f9fa;
        border-left: 4px solid #2575fc;
        padding: 15px;
        margin-bottom: 25px;
        border-radius: 0 8px 8px 0;
    }
    
    .info-box p {
        font-size: 14px;
        color: #666;
    }
    
    footer {
        background-color: rgba(255, 255, 255, 0.95);
        padding: 15px;
        text-align: center;
        color: #666;
        font-size: 14px;
    }
    
    @media (max-width: 600px) {
        .form-row {
            flex-direction: column;
            gap: 0;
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
            <div class="form-header">
                <h2>Student Admission Form</h2>
                <p>Please fill in your details to apply for admission</p>
            </div>
            
            <div class="form-content">
                <div class="info-box">
                    <p>All fields marked with * are mandatory. Please ensure the information provided is accurate.</p>
                </div>
                
                <form action="submitAdmission" method="post">
                    <div class="form-group">
                        <label for="name">Full Name *</label>
                        <input type="text" id="name" name="name" required placeholder="Enter your full name">
                    </div>
                    
                    <div class="form-group">
                        <label for="rollNo">Roll Number *</label>
                        <input type="number" id="rollNo" name="rollNo" required placeholder="Enter your roll number">
                    </div>
                    
                    <div class="form-row">
                        <div class="form-group">
                            <label for="marks1">Subject 1 Marks *</label>
                            <input type="number" id="marks1" name="marks1" required min="0" max="100" placeholder="0-100">
                        </div>
                        
                        <div class="form-group">
                            <label for="marks2">Subject 2 Marks *</label>
                            <input type="number" id="marks2" name="marks2" required min="0" max="100" placeholder="0-100">
                        </div>
                    </div>
                    
                    <div class="form-group">
                        <label for="marks3">Subject 3 Marks *</label>
                        <input type="number" id="marks3" name="marks3" required min="0" max="100" placeholder="0-100">
                    </div>
                    
                    <button type="submit" class="submit-btn">Submit Application</button>
                </form>
            </div>
        </div>
    </main>
    
    <footer>
        <p>&copy; 2023 Admission Portal. All rights reserved.</p>
    </footer>
</body>
</html>