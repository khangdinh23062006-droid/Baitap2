package vn.iotstar.connection;

import java.io.InputStream;
import java.sql.Connection;
import java.sql.DriverManager;
import java.util.Properties;

public class DBConnection {
    private static String server;
    private static String port;
    private static String dbName;
    private static String user;
    private static String password;

    static {
        try (InputStream input = DBConnection.class.getClassLoader().getResourceAsStream("db.properties")) {
            Properties prop = new Properties();
            if (input == null) {
                System.out.println("Sorry, unable to find db.properties");
            } else {
                prop.load(input);
                server = prop.getProperty("db.server");
                port = prop.getProperty("db.port");
                dbName = prop.getProperty("db.name");
                user = prop.getProperty("db.user");
                password = prop.getProperty("db.password");
            }
        } catch (Exception ex) {
            ex.printStackTrace();
        }
    }

    public static Connection getConnection() throws Exception {
        String url = "jdbc:sqlserver://" + server + ":" + port + ";databaseName=" + dbName + ";encrypt=true;trustServerCertificate=true;";
        Class.forName("com.microsoft.sqlserver.jdbc.SQLServerDriver");
        return DriverManager.getConnection(url, user, password);
    }
}
