<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%
    // request에는 브라우저에 대한 정보를 사용자에게 전달하는 많은 내용이 자동 저장
    StringBuffer url = request.getRequestURL();
    String uri = request.getRequestURI();
    String path = request.getContextPath();
    String query = request.getQueryString();
    String addr = request.getRemoteAddr();
%>
<!DOCTYPE html>
<html>
    <head>
        <title>request 객체</title>
    </head>

    <body>
        url 주소 : <%=url %><br>
        uri 주소 : <%=uri %><br>
        컨텍스트경로 : <%=path %><br>
        쿼리값 : <%=query %><br>
        접속 경로 : <%=addr %><br>
    </body>

</html>