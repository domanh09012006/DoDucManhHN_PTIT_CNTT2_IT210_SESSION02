1. Lỗi trong MyWebAppInitializer.java:


Giải thích: Khi cấu hình getServletMappings() là {"/api/*"}, bạn đang chỉ định rằng DispatcherServlet (bộ điều phối trung tâm của Spring MVC) chỉ tiếp nhận và xử lý các request bắt đầu bằng tiền tố /api/.

Hậu quả: Khi người dùng truy cập vào URL /welcome, request này không khớp với pattern /api/*, do đó nó sẽ bị bỏ qua bởi Spring và đẩy cho Web Server (Tomcat) xử lý. Vì Tomcat không tìm thấy tài nguyên nào ở /welcome, nó sẽ trả về lỗi 404 Not Found.

DispatcherServlet đang nghe: Chỉ những URL có dạng /api/something, ví dụ: /api/users, /api/products...


2. Lỗi trong WebConfig.java:


Hậu quả: @ComponentScan(basePackages = "com.demo.service") chỉ định cho Spring quét các Bean (như @Service, @Component) trong package com.demo.service.

Vấn đề: Controller của bạn (WelcomeController) nằm trong package com.demo.controller. Với cấu hình hiện tại, Spring sẽ không bao giờ tìm thấy @Controller này.

Hậu quả: Kể cả khi request đi qua được DispatcherServlet, Spring cũng sẽ báo không tìm thấy Handler phù hợp để xử lý URL /welcome.