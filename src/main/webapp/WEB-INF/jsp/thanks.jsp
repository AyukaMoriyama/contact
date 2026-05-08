<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>完了画面</title>
</head>
<body>

<h2>お問い合わせありがとうございました</h2>

名前: <c:out value="${onamae}" default="未入力"/><br>
メール: <c:out value="${mail}" default="未入力"/><br>
性別: <c:out value="${sex}" default="未入力"/><br>

種別:
<c:if test="${not empty cates}">
  <c:forEach var="c" items="${cates}">
    <c:out value="${c}" />　
  </c:forEach>
</c:if>
<c:if test="${empty cates}">
  未選択
</c:if>
<br>

エリア: <c:out value="${pref}" default="未選択"/><br>

メッセージ:<br>
<pre><c:out value="${message}" default="なし"/></pre>

<br>
<a href="<c:url value='/contact/input.jsp' />">戻る</a>

</body>
</html>