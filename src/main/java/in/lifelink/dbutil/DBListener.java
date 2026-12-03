package in.lifelink.dbutil;

import jakarta.servlet.ServletContext;
import jakarta.servlet.ServletContextEvent;
import jakarta.servlet.ServletContextListener;

public class DBListener implements ServletContextListener {

    @Override
    public void contextInitialized(ServletContextEvent event) {

        ServletContext context = event.getServletContext();

        String url = context.getInitParameter("url");
        String username = context.getInitParameter("username");
        String password = context.getInitParameter("password");

        DBConnection.initialize(url, username, password);

        System.out.println("Database configuration initialized successfully.");
    }

    @Override
    public void contextDestroyed(ServletContextEvent event) {

        System.out.println("Application stopped.");

    }

}