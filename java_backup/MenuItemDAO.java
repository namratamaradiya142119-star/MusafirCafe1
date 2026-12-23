
package com.musafir.cafe.dao;

import com.musafir.cafe.model.MenuItem;
import com.musafir.cafe.util.DB;

import java.math.BigDecimal;
import java.sql.*;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

public class MenuItemDAO {

    // CUSTOMER: Get only available menu items
    public List<MenuItem> getAllAvailableItems() throws SQLException {

        List<MenuItem> items = new ArrayList<>();

        String sql = "SELECT item_id, category_id, item_name, "
                   + "description, price, image_url, available "
                   + "FROM menu_items "
                   + "WHERE available = 1 "
                   + "ORDER BY category_id, item_name";

        try (Connection con = DB.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                items.add(mapMenuItem(rs));
            }
        }

        return items;
    }

    // ADMIN: Get all menu items
    public List<MenuItem> getAllItems() throws SQLException {

        List<MenuItem> items = new ArrayList<>();

        String sql = "SELECT item_id, category_id, item_name, "
                   + "description, price, image_url, available "
                   + "FROM menu_items "
                   + "ORDER BY category_id, item_name";

        try (Connection con = DB.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                items.add(mapMenuItem(rs));
            }
        }

        return items;
    }

    // Convert database row into MenuItem object
    private MenuItem mapMenuItem(ResultSet rs) throws SQLException {

        MenuItem item = new MenuItem();

        item.setItemId(rs.getInt("item_id"));
        item.setCategoryId(rs.getInt("category_id"));
        item.setItemName(rs.getString("item_name"));
        item.setDescription(rs.getString("description"));
        item.setPrice(rs.getDouble("price"));
        item.setImageUrl(rs.getString("image_url"));
        item.setAvailable(rs.getBoolean("available"));

        return item;
    }

    // ADMIN: Get all categories
    public List<Map<String, Object>> getAllCategories()
            throws SQLException {

        List<Map<String, Object>> categories = new ArrayList<>();

        String sql = "SELECT category_id, category_name "
                   + "FROM categories "
                   + "ORDER BY category_name";

        try (Connection con = DB.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {

                Map<String, Object> category = new HashMap<>();

                category.put("categoryId",
                             rs.getInt("category_id"));

                category.put("categoryName",
                             rs.getString("category_name"));

                categories.add(category);
            }
        }

        return categories;
    }

    // ADMIN: Add a new menu item
    public void addItem(int categoryId,
                        String itemName,
                        String description,
                        BigDecimal price,
                        String imageUrl) throws SQLException {

        String sql = "INSERT INTO menu_items "
                   + "(category_id, item_name, description, "
                   + "price, image_url, available) "
                   + "VALUES (?, ?, ?, ?, ?, 0)";

        try (Connection con = DB.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, categoryId);
            ps.setString(2, itemName);
            ps.setString(3, description);
            ps.setBigDecimal(4, price);
            ps.setString(5, imageUrl);

            ps.executeUpdate();
        }
    }

    // ADMIN: Update an existing menu item
    public void updateItem(int itemId,
                           int categoryId,
                           String itemName,
                           String description,
                           BigDecimal price,
                           String imageUrl) throws SQLException {

        String sql = "UPDATE menu_items "
                   + "SET category_id = ?, item_name = ?, "
                   + "description = ?, price = ?, image_url = ? "
                   + "WHERE item_id = ?";

        try (Connection con = DB.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, categoryId);
            ps.setString(2, itemName);
            ps.setString(3, description);
            ps.setBigDecimal(4, price);
            ps.setString(5, imageUrl);
            ps.setInt(6, itemId);

            int rowsUpdated = ps.executeUpdate();

            if (rowsUpdated == 0) {

                String checkSql =
                    "SELECT item_id FROM menu_items WHERE item_id = ?";

                try (PreparedStatement check =
                         con.prepareStatement(checkSql)) {

                    check.setInt(1, itemId);

                    try (ResultSet rs = check.executeQuery()) {
                        if (!rs.next()) {
                            throw new SQLException(
                                "No menu item found with ID: " + itemId);
                        }
                    }
                }
            }
        }
    }

    // ADMIN: Change availability
    public void updateAvailability(int itemId,
                                   boolean available)
            throws SQLException {

        String sql = "UPDATE menu_items "
                   + "SET available = ? "
                   + "WHERE item_id = ?";

        try (Connection con = DB.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setBoolean(1, available);
            ps.setInt(2, itemId);

            int rows = ps.executeUpdate();

            if (rows == 0) {
                throw new SQLException("Menu item not found.");
            }
        }
    }

    // ADMIN: Permanently delete an item if it has no order history
    public boolean deleteItem(int itemId) throws SQLException {

        String lockSql =
            "SELECT item_id FROM menu_items "
          + "WHERE item_id = ? FOR UPDATE";

        String orderSql =
            "SELECT COUNT(*) FROM order_items WHERE item_id = ?";

        String deleteSql =
            "DELETE FROM menu_items WHERE item_id = ?";

        try (Connection con = DB.getConnection()) {

            con.setAutoCommit(false);

            try {

                // Check and lock the menu item
                try (PreparedStatement ps =
                         con.prepareStatement(lockSql)) {

                    ps.setInt(1, itemId);

                    try (ResultSet rs = ps.executeQuery()) {
                        if (!rs.next()) {
                            throw new SQLException(
                                "Menu item not found.");
                        }
                    }
                }

                // Check whether previous orders use this item
                try (PreparedStatement ps =
                         con.prepareStatement(orderSql)) {

                    ps.setInt(1, itemId);

                    try (ResultSet rs = ps.executeQuery()) {

                        if (rs.next() && rs.getInt(1) > 0) {
                            con.rollback();
                            return false;
                        }
                    }
                }

                // Delete only if no order history exists
                try (PreparedStatement ps =
                         con.prepareStatement(deleteSql)) {

                    ps.setInt(1, itemId);

                    int rows = ps.executeUpdate();

                    if (rows == 0) {
                        throw new SQLException(
                            "Unable to delete menu item.");
                    }
                }

                con.commit();
                return true;

            } catch (SQLException e) {

                con.rollback();
                throw e;

            } finally {

                con.setAutoCommit(true);
            }
        }
    }
}
