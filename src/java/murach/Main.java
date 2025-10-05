package murach;

import org.apache.catalina.Context;
import org.apache.catalina.startup.Tomcat;

import java.io.File;

public class Main {
    public static void main(String[] args) throws Exception {
        // Get port from environment variable (Render sets this)
        String port = System.getenv("PORT");
        if (port == null || port.isEmpty()) {
            port = "8080";
        }

        // Create Tomcat instance
        Tomcat tomcat = new Tomcat();
        tomcat.setPort(Integer.parseInt(port));
        tomcat.getConnector(); // Trigger the creation of the default connector

        // Add webapp context
        String webappDirLocation = "web/";
        Context context = tomcat.addWebapp("/", new File(webappDirLocation).getAbsolutePath());
        context.setParentClassLoader(Main.class.getClassLoader());

        System.out.println("Starting server on port: " + port);
        tomcat.start();
        tomcat.getServer().await();
    }
}