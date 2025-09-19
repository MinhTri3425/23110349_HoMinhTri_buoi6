//package com.example.demo.vn.iotstar.config;
//
//import org.apache.catalina.*;
//import org.apache.catalina.WebResourceRoot;
//import org.springframework.util.ResourceUtils;
//
//import java.net.URI;
//import java.net.URL;
//
//public class JSPStaticResourceConfigurer implements LifecycleListener {
//    private final Context context;
//
//    public JSPStaticResourceConfigurer(Context context) {
//        this.context = context;
//    }
//
//    // Phục vụ static bên trong jar
//    private final String subPath = "/META-INF/resources";
//
//    @Override
//    public void lifecycleEvent(LifecycleEvent event) {
//        if (!Lifecycle.CONFIGURE_START_EVENT.equals(event.getType())) return;
//
//        URL finalLocation = getUrl();
//        this.context.getResources().createWebResourceSet(
//                WebResourceRoot.ResourceSetType.RESOURCE_JAR,
//                "/",
//                finalLocation,
//                subPath
//        );
//    }
//
//    private URL getUrl() {
//        URL location = this.getClass().getProtectionDomain().getCodeSource().getLocation();
//
//        if (ResourceUtils.isFileURL(location)) {
//            // Chạy dạng exploded (từ IDE)
//            return location;
//        } else if (ResourceUtils.isJarURL(location)) {
//            // Chạy dạng fat jar
//            try {
//                String locationStr = location.getPath()
//                        .replaceFirst("^nested:", "")
//                        .replaceFirst("/!BOOT-INF/classes/!/$", "!/");
//                return new URI("jar:file", locationStr, null).toURL();
//            } catch (Exception e) {
//                throw new IllegalStateException("Unable to add new JSP source URI to tomcat resources", e);
//            }
//        } else {
//            throw new IllegalStateException("Can not add tomcat resources, unhandleable url: " + location);
//        }
//    }
//}
