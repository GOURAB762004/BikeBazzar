<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Manage Orders - Admin Panel</title>
    <style>
        body {
            font-family: 'Poppins', sans-serif;
            background: #f8f9fa;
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
            width: 95%;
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
            background: #0984e3;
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
    </style>
</head>
<body>
    <h2>Manage Orders</h2>

    <table>
        <tr>
            <th>Order ID</th>
            <th>Customer</th>
            <th>Email</th>
            <th>Phone</th>
            <th>Address</th>
            <th>City</th>
            <th>Pincode</th>
            <th>Bike</th>
            <th>Price (₹)</th>
            <th>Visit Date</th>
            <th>Status</th>
            <th>Action</th>
        </tr>

        <%
            List<Map<String, Object>> ordersList = (List<Map<String, Object>>) request.getAttribute("ordersList");
            if (ordersList != null && !ordersList.isEmpty()) {
                for (Map<String, Object> order : ordersList) {
        %>
            <tr>
                <td><%= order.get("order_id") %></td>
                <td><%= order.get("customer_name") %></td>
                <td><%= order.get("email") %></td>
                <td><%= order.get("phone") %></td>
                <td><%= order.get("address") %></td>
                <td><%= order.get("city") %></td>
                <td><%= order.get("pincode") %></td>
                <td><%= order.get("bike_name") %></td>
                <td><%= order.get("bike_price") %></td>
                <td><%= order.get("visit_date") %></td>
                <td><%= order.get("status") %></td>
                <td>
                    <form action="DeleteOrderServlet" method="post" style="display:inline;">
                        <input type="hidden" name="order_id" value="<%= order.get("order_id") %>">
                        <button class="delete-btn" type="submit">Delete</button>
                    </form>
                </td>
            </tr>
        <%
                }
            } else {
        %>
            <tr><td colspan="12">No orders found.</td></tr>
        <%
            }
        %>
    </table>
</body>
</html>
