
package com.musafir.cafe.dao;

import com.musafir.cafe.util.DB;
import java.sql.*;
import java.util.*;

public class CartDAO {

    // Add an item or increase its quantity
    public void addItem(int userId, int itemId, int quantity)
            throws SQLException {

        if (quantity <= 0) {
            throw new IllegalArgumentException(
                "Quantity must be greater than zero."
            );
        }

        String checkSql =
            "SELECT cart_item_id, quantity FROM cart_items "
            + "WHERE user_id = ? AND item_id = ?";

        try (Connection con = DB.getConnection();
             PreparedStatement check =
                 con.prepareStatement(checkSql)) {

            check.setInt(1, userId);
            check.setInt(2, itemId);

            try (ResultSet rs = check.executeQuery()) {

                if (rs.next()) {
                    int cartItemId = rs.getInt("cart_item_id");
                    int oldQuantity = rs.getInt("quantity");

                    String updateSql =
                        "UPDATE cart_items SET quantity = ? "
                        + "WHERE cart_item_id = ? AND user_id = ?";

                    try (PreparedStatement update =
                             con.prepareStatement(updateSql)) {

                        update.setInt(1, oldQuantity + quantity);
                        update.setInt(2, cartItemId);
                        update.setInt(3, userId);
                        update.executeUpdate();
                    }

                } else {
                    String insertSql =
                        "INSERT INTO cart_items "
                        + "(user_id, item_id, quantity) VALUES (?, ?, ?)";

                    try (PreparedStatement insert =
                             con.prepareStatement(insertSql)) {

                        insert.setInt(1, userId);
                        insert.setInt(2, itemId);
                        insert.setInt(3, quantity);
                        insert.executeUpdate();
                    }
                }
            }
        }
    }

    // Update an item's quantity
    public void updateQuantity(int userId, int itemId, int quantity)
            throws SQLException {

        if (quantity <= 0) {
            removeItem(userId, itemId);
            return;
        }

        String sql =
            "UPDATE cart_items SET quantity = ? "
            + "WHERE user_id = ? AND item_id = ?";

        try (Connection con = DB.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, quantity);
            ps.setInt(2, userId);
            ps.setInt(3, itemId);
            ps.executeUpdate();
        }
    }

    // Remove an item from the cart
    public void removeItem(int userId, int itemId)
            throws SQLException {

        String sql =
            "DELETE FROM cart_items "
            + "WHERE user_id = ? AND item_id = ?";

        try (Connection con = DB.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, userId);
            ps.setInt(2, itemId);
            ps.executeUpdate();
        }
    }

    // Get all cart items for a customer
    public List<Map<String, Object>> getCartItems(int userId)
            throws SQLException {

        List<Map<String, Object>> items = new ArrayList<>();

        String sql =
            "SELECT c.item_id, m.item_name, m.description, "
            + "m.price, m.image_url, c.quantity, "
            + "(m.price * c.quantity) AS subtotal "
            + "FROM cart_items c "
            + "JOIN menu_items m ON c.item_id = m.item_id "
            + "WHERE c.user_id = ? AND m.available = 1 "
            + "ORDER BY c.cart_item_id DESC";

        try (Connection con = DB.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, userId);

            try (ResultSet rs = ps.executeQuery()) {

                while (rs.next()) {

                    Map<String, Object> item = new LinkedHashMap<>();

                    item.put("itemId", rs.getInt("item_id"));
                    item.put("itemName", rs.getString("item_name"));
                    item.put("description", rs.getString("description"));
                    item.put("price", rs.getBigDecimal("price"));
                    item.put("imageUrl", rs.getString("image_url"));
                    item.put("quantity", rs.getInt("quantity"));
                    item.put("subtotal", rs.getBigDecimal("subtotal"));

                    items.add(item);
                }
            }
        }

        return items;
    }
}
