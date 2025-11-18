<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Student Profile - <%= request.getAttribute("name") %></title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: #f5f5f5;
            min-height: 100vh;
            padding: 40px 20px;
        }

        .container {
            max-width: 800px;
            margin: 0 auto;
        }

        .profile-card {
            background: white;
            border-radius: 8px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
            overflow: hidden;
        }

        .header {
            background: #1a1a1a;
            color: white;
            padding: 40px;
            text-align: center;
        }

        .avatar {
            width: 100px;
            height: 100px;
            background: #333;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 50px;
            margin: 0 auto 20px;
            overflow: hidden;
        }

        .avatar img {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }

        .header h1 {
            font-size: 2em;
            margin-bottom: 5px;
            font-weight: 600;
        }

        .student-id {
            font-size: 1em;
            opacity: 0.8;
            color: #ccc;
        }

        .content {
            padding: 40px;
        }

        .info-section {
            margin-bottom: 25px;
            padding-bottom: 25px;
            border-bottom: 1px solid #e5e5e5;
        }

        .info-section:last-child {
            border-bottom: none;
            margin-bottom: 0;
        }

        .info-label {
            font-weight: 600;
            color: #1a1a1a;
            font-size: 0.95em;
            margin-bottom: 8px;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            font-size: 0.85em;
        }

        .info-value {
            color: #333;
            font-size: 1em;
            line-height: 1.6;
        }

        .introduction-text {
            background: #fafafa;
            padding: 15px;
            border-radius: 4px;
            border-left: 3px solid #333;
        }

        .button-group {
            display: flex;
            gap: 15px;
            margin-top: 30px;
        }

        .btn {
            flex: 1;
            padding: 12px;
            border: none;
            border-radius: 4px;
            font-size: 14px;
            font-weight: 500;
            cursor: pointer;
            transition: all 0.3s ease;
            text-decoration: none;
            text-align: center;
            display: inline-block;
        }

        .btn-primary {
            background: #1a1a1a;
            color: white;
        }

        .btn-primary:hover {
            background: #333;
        }

        .btn-secondary {
            background: #e5e5e5;
            color: #333;
        }

        .btn-secondary:hover {
            background: #d5d5d5;
        }

        .success-badge {
            display: inline-block;
            background: #333;
            color: white;
            padding: 6px 14px;
            border-radius: 4px;
            font-size: 0.85em;
            margin-bottom: 25px;
        }

        .edit-form {
            display: none;
            background: #fafafa;
            padding: 25px;
            border-radius: 4px;
            margin-top: 20px;
        }

        .edit-form.active {
            display: block;
        }

        .form-group {
            margin-bottom: 15px;
        }

        .form-group label {
            display: block;
            font-weight: 600;
            color: #1a1a1a;
            font-size: 0.9em;
            margin-bottom: 5px;
        }

        .form-group input[type="text"],
        .form-group input[type="email"],
        .form-group textarea {
            width: 100%;
            padding: 10px;
            border: 1px solid #ddd;
            border-radius: 4px;
            font-size: 14px;
            font-family: inherit;
        }

        .form-group textarea {
            resize: vertical;
            min-height: 80px;
        }

        .form-group input[type="file"] {
            width: 100%;
            padding: 8px;
            border: 1px solid #ddd;
            border-radius: 4px;
            font-size: 14px;
            background: white;
            cursor: pointer;
        }

        .profile-view {
            display: block;
        }

        .profile-view.hidden {
            display: none;
        }

        @media (max-width: 600px) {
            .button-group {
                flex-direction: column;
            }
            
            .header h1 {
                font-size: 1.8em;
            }
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="profile-card">
            <div class="header">
                <div class="avatar">
                    <% 
                        String photoData = (String) request.getAttribute("photoData");
                        if (photoData != null && !photoData.isEmpty()) {
                    %>
                        <img src="<%= photoData %>" alt="Profile Picture">
                    <% } else { %>
                        👤
                    <% } %>
                </div>
                <h1><%= request.getAttribute("name") %></h1>
                <p class="student-id"><%= request.getAttribute("studentId") %></p>
            </div>

            <div class="content">
                <% 
                    Boolean updated = (Boolean) request.getAttribute("updated");
                    if (updated != null && updated) {
                %>
                    <div class="success-badge">Profile Updated Successfully</div>
                <% } else { %>
                    <div class="success-badge">Profile Created Successfully</div>
                <% } %>

                <div class="profile-view" id="profileView">
                    <div class="info-section">
                        <div class="info-label">Program</div>
                        <div class="info-value"><%= request.getAttribute("program") %></div>
                    </div>

                    <div class="info-section">
                        <div class="info-label">Email Address</div>
                        <div class="info-value"><%= request.getAttribute("email") %></div>
                    </div>

                    <div class="info-section">
                        <div class="info-label">Hobbies</div>
                        <div class="info-value"><%= request.getAttribute("hobbies") %></div>
                    </div>

                    <div class="info-section">
                        <div class="info-label">About Me</div>
                        <div class="info-value">
                            <div class="introduction-text">
                                <%= request.getAttribute("introduction") %>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="edit-form" id="editForm">
                    <form action="ProfileServlet" method="post" enctype="multipart/form-data">
                        <input type="hidden" name="action" value="update">
                        
                        <div class="form-group">
                            <label for="name">Full Name</label>
                            <input type="text" id="name" name="name" value="<%= request.getAttribute("name") %>" required>
                        </div>

                        <div class="form-group">
                            <label for="studentId">Student ID</label>
                            <input type="text" id="studentId" name="studentId" value="<%= request.getAttribute("studentId") %>" required>
                        </div>

                        <div class="form-group">
                            <label for="program">Program</label>
                            <input type="text" id="program" name="program" value="<%= request.getAttribute("program") %>" required>
                        </div>

                        <div class="form-group">
                            <label for="email">Email Address</label>
                            <input type="email" id="email" name="email" value="<%= request.getAttribute("email") %>" required>
                        </div>

                        <div class="form-group">
                            <label for="hobbies">Hobbies</label>
                            <input type="text" id="hobbies" name="hobbies" value="<%= request.getAttribute("hobbies") %>">
                        </div>

                        <div class="form-group">
                            <label for="introduction">Short Introduction</label>
                            <textarea id="introduction" name="introduction"><%= request.getAttribute("introduction") %></textarea>
                        </div>

                        <div class="form-group">
                            <label for="photo">Change Profile Picture</label>
                            <input type="file" id="photo" name="photo" accept="image/*">
                            <small style="color: #666; font-size: 0.85em;">Leave empty to keep current picture</small>
                        </div>

                        <div class="button-group">
                            <button type="submit" class="btn btn-primary">Save Changes</button>
                            <button type="button" class="btn btn-secondary" onclick="cancelEdit()">Cancel</button>
                        </div>
                    </form>
                </div>

                <div class="button-group">
                    <a href="index.html" class="btn btn-primary">Create New Profile</a>
                    <button onclick="window.print()" class="btn btn-secondary">Print Profile</button>
                </div>
            </div>
        </div>
    </div>
</body>
</html>