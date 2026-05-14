<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Manage Reviews - Admin Panel</title>
    <style>
        body {
            font-family: 'Poppins', sans-serif;
            background: #f5f6fa;
            margin: 0;
            padding: 0;
        }
        h2 {
            text-align: center;
            background: #2d3436;
            color: white;
            padding: 15px;
            margin: 0;
        }
        table {
            width: 90%;
            margin: 30px auto;
            border-collapse: collapse;
            background: #fff;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
        }
        th, td {
            padding: 10px 12px;
            border-bottom: 1px solid #ddd;
            text-align: center;
            font-size: 14px;
        }
        th {
            background: #6c5ce7;
            color: white;
        }
        tr:hover {
            background: #f1f2f6;
        }
        .delete-btn {
            background: #d63031;
            color: white;
            padding: 6px 12px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
        }
        .delete-btn:hover {
            background: #c0392b;
        }
        .stars {
            color: #f1c40f;
        }
    </style>
</head>
<body>
    <h2>Manage User Reviews</h2>

    <table>
        <tr>
            <th>Review ID</th>
            <th>Username</th>
            <th>Comment</th>
            <th>Rating</th>
            <th>Date</th>
            <th>Action</th>
        </tr>

        <%
            List<Map<String, Object>> reviewsList = (List<Map<String, Object>>) request.getAttribute("reviewsList");
            if (reviewsList != null && !reviewsList.isEmpty()) {
                for (Map<String, Object> rev : reviewsList) {
                    int rating = (Integer) rev.get("rating");
        %>
            <tr>
                <td><%= rev.get("review_id") %></td>
                <td><%= rev.get("username") %></td>
                <td><%= rev.get("comment") %></td>
                <td class="stars">
                    <%
                        for (int i = 0; i < rating; i++) { out.print("★"); }
                        for (int i = rating; i < 5; i++) { out.print("☆"); }
                    %>
                </td>
                <td><%= rev.get("created_at") %></td>
                <td>
                    <form action="DeleteReviewServlet" method="post" style="display:inline;">
                        <input type="hidden" name="review_id" value="<%= rev.get("review_id") %>">
                        <button type="submit" class="delete-btn">Delete</button>
                    </form>
                </td>
            </tr>
        <%
                }
            } else {
        %>
            <tr><td colspan="6">No reviews found.</td></tr>
        <%
            }
        %>
    </table>
</body>
</html>
