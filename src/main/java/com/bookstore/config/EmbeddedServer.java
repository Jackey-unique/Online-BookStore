package com.bookstore.config;

import java.io.File;

import org.apache.catalina.Context;
import org.apache.catalina.webresources.StandardRoot;
import org.apache.catalina.startup.Tomcat;

public class EmbeddedServer {
    public static void main(String[] args) throws Exception {
        int port = Integer.parseInt(System.getProperty("server.port", "8081"));
        String webappDir = new File("src/main/webapp").getAbsolutePath();

        Tomcat tomcat = new Tomcat();
        tomcat.setPort(port);
        tomcat.getConnector();

        Context context = tomcat.addWebapp("", webappDir);
        File classesDir = new File("target/classes");
        context.setParentClassLoader(EmbeddedServer.class.getClassLoader());
        StandardRoot resources = new StandardRoot(context);
        context.setResources(resources);
        context.getResources().createWebResourceSet(
            org.apache.catalina.WebResourceRoot.ResourceSetType.POST,
            "/WEB-INF/classes",
            classesDir.getAbsolutePath(),
            null,
            "/"
        );

        tomcat.start();
        System.out.println("Readers' Market is running at http://localhost:" + port + "/");
        tomcat.getServer().await();
    }
}
