
package com.musafir.cafe.util;

import java.sql.Connection;

public class DBTest {

    public static void main(String[] args) {
        try (Connection con = DB.getConnection()) {
            System.out.println("================================");
            System.out.println("MUSAFIR CAFE DATABASE CONNECTED!");
            System.out.println("================================");
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
