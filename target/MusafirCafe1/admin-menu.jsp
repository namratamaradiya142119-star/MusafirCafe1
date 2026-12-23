
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="java.util.Map"%>
<%@page import="com.musafir.cafe.model.MenuItem"%>

<%!
    private String esc(Object value) {
        if (value == null) return "";

        return value.toString()
            .replace("&", "&amp;")
            .replace("<", "&lt;")
            .replace(">", "&gt;")
            .replace("\"", "&quot;")
            .replace("'", "&#39;");
    }
%>

<%
    if (session.getAttribute("userId") == null ||
        !"ADMIN".equalsIgnoreCase(
            String.valueOf(session.getAttribute("role")))) {

        response.sendRedirect(request.getContextPath() + "/login");
        return;
    }

    response.setHeader("Cache-Control",
        "no-store, no-cache, must-revalidate");
    response.setHeader("Pragma", "no-cache");

    List<MenuItem> items =
        (List<MenuItem>) request.getAttribute("menuItems");

    List<Map<String, Object>> categories =
        (List<Map<String, Object>>) request.getAttribute("categories");

    String message =
        (String) session.getAttribute("adminMessage");

    String error =
        (String) session.getAttribute("adminError");

    session.removeAttribute("adminMessage");
    session.removeAttribute("adminError");
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Musafir Café | Menu Management</title>

    <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@600;700&family=Poppins:wght@400;500;600;700&display=swap"
          rel="stylesheet">

    <style>
        * { box-sizing: border-box; }

        :root {
            --espresso: #241914;
            --coffee: #35251E;
            --coffee-light: #49362C;
            --champagne: #C5A16B;
            --ivory: #F5F0E8;
            --mocha: #80634F;
            --taupe: #D8CBB9;
            --white: #FFFFFF;
            --danger: #A63E36;
            --success: #416B50;
        }

        body {
            margin: 0;
            font-family: 'Poppins', sans-serif;
            background: var(--ivory);
            color: var(--espresso);
        }

        .header {
            background: var(--espresso);
            color: var(--ivory);
            padding: 23px 7%;
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 15px;
            box-shadow: 0 4px 15px rgba(36,25,20,.15);
        }

        .brand {
            font-family: 'Playfair Display', serif;
            font-size: 25px;
            font-weight: 700;
            color: var(--champagne);
        }

        .back-link {
            color: var(--espresso);
            background: var(--champagne);
            padding: 10px 20px;
            border-radius: 5px;
            text-decoration: none;
            font-size: 12px;
            font-weight: 600;
        }

        .back-link:hover { background: var(--ivory); }

        .container {
            max-width: 1500px;
            margin: auto;
            padding: 45px 6%;
        }

        h1, h2, h3 {
            font-family: 'Playfair Display', serif;
        }

        .page-label {
            color: var(--mocha);
            font-size: 11px;
            letter-spacing: 3px;
            font-weight: 600;
            text-transform: uppercase;
            margin-bottom: 10px;
        }

        h1 { font-size: 37px; margin: 0 0 10px; }

        .page-description {
            color: var(--mocha);
            font-size: 13px;
            line-height: 1.8;
            margin-bottom: 35px;
        }

        .panel {
            background: var(--white);
            padding: 30px;
            margin: 25px 0;
            border-radius: 12px;
            border: 1px solid var(--taupe);
            box-shadow: 0 5px 20px rgba(36,25,20,.045);
        }

        .panel h2 {
            font-size: 25px;
            margin: 0 0 25px;
            color: var(--espresso);
        }

        .panel-subtitle {
            color: var(--mocha);
            font-size: 12px;
            margin-top: -15px;
            margin-bottom: 22px;
            line-height: 1.7;
        }

        label {
            display: block;
            font-weight: 600;
            font-size: 12px;
            margin-top: 13px;
            color: var(--coffee);
        }

        input, select, textarea {
            width: 100%;
            padding: 12px;
            margin: 7px 0 13px;
            border: 1px solid var(--taupe);
            border-radius: 6px;
            font-family: 'Poppins', sans-serif;
            font-size: 13px;
            color: var(--espresso);
            background: #FFFEFC;
            outline: none;
        }

        input:focus, select:focus, textarea:focus {
            border-color: var(--champagne);
            box-shadow: 0 0 0 3px rgba(197,161,107,.15);
        }

        textarea {
            min-height: 85px;
            resize: vertical;
        }

        .add-form { max-width: 850px; }

        .hint {
            font-size: 11px;
            color: var(--mocha);
            margin-top: -7px;
            margin-bottom: 12px;
        }

        button {
            padding: 11px 17px;
            background: var(--espresso);
            color: var(--white);
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-family: 'Poppins', sans-serif;
            font-size: 12px;
            font-weight: 500;
            transition: .3s;
        }

        button:hover {
            background: var(--champagne);
            color: var(--espresso);
        }

        .delete-button {
            background: var(--danger);
            margin-top: 12px;
        }

        .delete-button:hover {
            background: #7D2925;
            color: white;
        }

        .availability-button { background: var(--coffee-light); }

        .message, .error {
            padding: 15px 18px;
            border-left: 4px solid;
            border-radius: 6px;
            font-size: 13px;
            margin: 20px 0;
        }

        .message {
            background: #E8EFE6;
            border-color: var(--success);
            color: #315A3D;
        }

        .error {
            background: #F8E8E5;
            border-color: var(--danger);
            color: #842F29;
        }

        .table-wrap {
            overflow-x: auto;
            border-radius: 8px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            min-width: 1050px;
        }

        th, td {
            padding: 15px;
            text-align: left;
            vertical-align: top;
            border-bottom: 1px solid #EAE3D8;
        }

        th {
            background: var(--espresso);
            color: var(--champagne);
            font-size: 12px;
            font-weight: 600;
        }

        td {
            font-size: 12px;
            color: var(--coffee);
        }

        tbody tr:hover { background: #FCFAF6; }

        .photo, .preview {
            object-fit: cover;
            border-radius: 8px;
            background: var(--ivory);
            border: 1px solid var(--taupe);
        }

        .photo {
            width: 115px;
            height: 95px;
        }

        .preview {
            width: 150px;
            height: 115px;
            margin: 5px 0 12px;
        }

        .photo-placeholder {
            width: 115px;
            height: 95px;
            background: var(--ivory);
            border: 1px dashed var(--taupe);
            border-radius: 8px;
            display: flex;
            align-items: center;
            justify-content: center;
            color: var(--mocha);
            font-size: 11px;
            text-align: center;
            padding: 8px;
        }

        .status {
            display: inline-block;
            font-weight: 600;
            color: var(--success);
            background: #E8EFE6;
            padding: 5px 9px;
            border-radius: 4px;
            font-size: 10px;
        }

        .status.unavailable {
            color: var(--danger);
            background: #F8E8E5;
        }

        .edit-form { min-width: 250px; }
        .edit-form button { margin-top: 5px; }

        .empty-state {
            text-align: center;
            color: var(--mocha);
            padding: 35px;
        }

        .footer {
            text-align: center;
            padding: 25px;
            color: var(--mocha);
            font-size: 11px;
            border-top: 1px solid var(--taupe);
            margin-top: 35px;
        }

        .footer strong {
            color: var(--coffee);
            font-family: 'Playfair Display', serif;
            font-size: 16px;
        }

        @media(max-width: 650px) {
            .header { padding: 20px 5%; }
            .container { padding: 30px 4%; }
            h1 { font-size: 29px; }
            .panel { padding: 19px; }
            .panel h2 { font-size: 22px; }
        }
    </style>
</head>

<body>

<header class="header">
    <div class="brand">Musafir Café | Admin</div>

    <a class="back-link"
       href="<%=request.getContextPath()%>/admin/dashboard">
        ← Back to Dashboard
    </a>
</header>

<div class="container">

    <div class="page-label">Administration Panel</div>

    <h1>Menu Management</h1>

    <p class="page-description">
        Manage your café menu, update item details,
        add food photos and control availability.
    </p>

    <% if (message != null) { %>
        <div class="message" role="status">
            <%=esc(message)%>
        </div>
    <% } %>

    <% if (error != null) { %>
        <div class="error" role="alert">
            <%=esc(error)%>
        </div>
    <% } %>

    <div class="panel">

        <h2>+ Add New Menu Item</h2>

        <p class="panel-subtitle">
            Add a new food or beverage item to your café menu.
        </p>

        <form class="add-form"
              method="post"
              action="<%=request.getContextPath()%>/admin/menu">

            <input type="hidden" name="action" value="add">

            <label>Category</label>

            <select name="categoryId" required>
                <option value="">Select Category</option>

                <% if (categories != null) {
                    for (Map<String, Object> c : categories) { %>

                    <option value="<%=esc(c.get("categoryId"))%>">
                        <%=esc(c.get("categoryName"))%>
                    </option>

                <%  }
                } %>
            </select>

            <label>Item Name</label>

            <input type="text"
                   name="itemName"
                   maxlength="150"
                   placeholder="Example: Cappuccino"
                   required>

            <label>Description</label>

            <textarea name="description"
                      maxlength="500"
                      placeholder="Enter item description"></textarea>

            <label>Price (₹)</label>

            <input type="number"
                   name="price"
                   min="0.01"
                   step="0.01"
                   placeholder="Example: 149"
                   required>

            <label>Food Photo URL</label>

            <input type="url"
                   name="imageUrl"
                   maxlength="500"
                   placeholder="Paste direct image URL"
                   oninput="previewImage(this, 'addPreview')">

            <p class="hint">
                Use a direct image link beginning with https:// or http://
            </p>

            <img id="addPreview"
                 class="preview"
                 alt="New item photo preview"
                 style="display:none"
                 onerror="this.style.display='none'">

            <br>

            <button type="submit">+ Add Menu Item</button>
        </form>
    </div>

    <div class="panel">

        <h2>Existing Menu Items</h2>

        <p class="panel-subtitle">
            Review, edit and manage your existing café menu items.
        </p>

        <div class="table-wrap">

            <table>
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Photo</th>
                        <th>Current Item</th>
                        <th>Edit Details</th>
                        <th>Availability / Delete</th>
                    </tr>
                </thead>

                <tbody>

                <% if (items != null && !items.isEmpty()) {
                    for (MenuItem item : items) {

                        String photoUrl = item.getImageUrl();
                        String previewId = "preview_" + item.getItemId();
                %>

                <tr>
                    <td><strong>#<%=item.getItemId()%></strong></td>

                    <td>
                        <% if (photoUrl != null &&
                               !photoUrl.trim().isEmpty()) { %>

                            <img class="photo"
                                 src="<%=esc(photoUrl)%>"
                                 alt="<%=esc(item.getItemName())%>"
                                 onerror="this.style.display='none'">

                        <% } else { %>

                            <div class="photo-placeholder">
                                No photo added
                            </div>

                        <% } %>
                    </td>

                    <td>
                        <strong><%=esc(item.getItemName())%></strong>
                        <br><br>
                        <strong>₹<%=item.getPrice()%></strong>
                        <br><br>

                        <span class="status <%=item.isAvailable()
                            ? "" : "unavailable"%>">
                            <%=item.isAvailable()
                                ? "Available" : "Unavailable"%>
                        </span>
                    </td>

                    <td>
                        <form class="edit-form"
                              method="post"
                              action="<%=request.getContextPath()%>/admin/menu">

                            <input type="hidden" name="action" value="update">

                            <input type="hidden"
                                   name="itemId"
                                   value="<%=item.getItemId()%>">

                            <label>Category</label>

                            <select name="categoryId" required>

                                <% if (categories != null) {
                                    for (Map<String, Object> c : categories) {

                                        String categoryId =
                                            String.valueOf(c.get("categoryId"));

                                        boolean selected =
                                            categoryId.equals(
                                                String.valueOf(item.getCategoryId())
                                            );
                                %>

                                    <option value="<%=esc(categoryId)%>"
                                        <%=selected ? "selected" : ""%>>
                                        <%=esc(c.get("categoryName"))%>
                                    </option>

                                <%  }
                                } %>

                            </select>

                            <label>Item Name</label>

                            <input type="text"
                                   name="itemName"
                                   value="<%=esc(item.getItemName())%>"
                                   maxlength="150"
                                   required>

                            <label>Description</label>

                            <textarea name="description"
                                      maxlength="500"><%=esc(item.getDescription())%></textarea>

                            <label>Price (₹)</label>

                            <input type="number"
                                   name="price"
                                   value="<%=item.getPrice()%>"
                                   min="0.01"
                                   step="0.01"
                                   required>

                            <label>Photo URL</label>

                            <input type="url"
                                   name="imageUrl"
                                   value="<%=esc(photoUrl)%>"
                                   maxlength="500"
                                   placeholder="Paste image URL"
                                   oninput="previewImage(this, '<%=previewId%>')">

                            <img id="<%=previewId%>"
                                 class="preview"
                                 src="<%=esc(photoUrl)%>"
                                 alt="Photo preview"
                                 style="<%=photoUrl == null ||
                                     photoUrl.trim().isEmpty()
                                     ? "display:none" : ""%>"
                                 onerror="this.style.display='none'">

                            <button type="submit">Update Item</button>
                        </form>
                    </td>

                    <td>

                        <form method="post"
                              action="<%=request.getContextPath()%>/admin/menu">

                            <input type="hidden"
                                   name="action"
                                   value="availability">

                            <input type="hidden"
                                   name="itemId"
                                   value="<%=item.getItemId()%>">

                            <input type="hidden"
                                   name="available"
                                   value="<%=item.isAvailable() ? "0" : "1"%>">

                            <button type="submit"
                                    class="availability-button">
                                <%=item.isAvailable()
                                    ? "Make Unavailable"
                                    : "Make Available"%>
                            </button>
                        </form>

                        <form method="post"
                              action="<%=request.getContextPath()%>/admin/menu"
                              onsubmit="return confirm('Are you sure you want to delete this menu item?');">

                            <input type="hidden"
                                   name="action"
                                   value="delete">

                            <input type="hidden"
                                   name="itemId"
                                   value="<%=item.getItemId()%>">

                            <button type="submit" class="delete-button">
                                Delete Item
                            </button>
                        </form>
                    </td>
                </tr>

                <%  }
                } else { %>

                    <tr>
                        <td colspan="5" class="empty-state">
                            No menu items found.
                        </td>
                    </tr>

                <% } %>

                </tbody>
            </table>
        </div>
    </div>

    <footer class="footer">
        <strong>Musafir Café</strong>
        <p>Good Food. Warm Moments. Beautiful Journeys.</p>
        <p>© 2026 Musafir Café. All Rights Reserved.</p>
    </footer>

</div>

<script>
    function previewImage(input, previewId) {

        var preview = document.getElementById(previewId);
        var url = input.value.trim();

        if (url !== "" &&
            (url.startsWith("https://") ||
             url.startsWith("http://"))) {

            preview.src = url;
            preview.style.display = "block";

        } else {

            preview.removeAttribute("src");
            preview.style.display = "none";
        }
    }
</script>

</body>
</html>
