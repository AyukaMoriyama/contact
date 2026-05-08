<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>確認画面</title>
</head>
<body>

<form action="<c:url value='/thanks' />" method="post">

名前: ${onamae}<br>
メール: ${mail}<br>
性別: ${sex}<br>

種別:
<c:forEach var="c" items="${cates}">
  ${c}
</c:forEach>
<br>

エリア: ${pref}<br>

メッセージ:<br>
<pre>${message}</pre>

<!-- hidden -->
<input type="hidden" name="onamae" value="${onamae}">
<input type="hidden" name="mail_address" value="${mail}">
<input type="hidden" name="sex" value="${sex}">
<input type="hidden" name="pref" value="${pref}">
<input type="hidden" name="message" value="${message}">

<c:forEach var="c" items="${cates}">
  <input type="hidden" name="cates" value="${c}">
</c:forEach>

<button type="submit">送信</button>

</form>

</body>
</html>