<%@ page contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
<title>Insert title here</title>
<!-- 컨트롤러에서 발생한 메시지를 jsp에서 alert으로 띄워준다 -->
<script type="text/javascript">
var message = "${msg}"; 
var returnUrl = "${url}"; 
alert(message);
location.href = "<c:url value='${url}'/>";
</script>

</head>
<body>
</body>
</html>