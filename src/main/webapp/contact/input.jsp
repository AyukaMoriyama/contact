<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>お問い合わせ</title>
</head>
<body>

<h2>お問い合わせフォーム</h2>

<form action="<c:url value='/confirm' />" method="post">

    <!-- 名前 -->
    名前: <input type="text" name="onamae"><br><br>

    <!-- メール -->
    メール: <input type="email" name="mail_address"><br><br>

    <!-- 性別 -->
    性別:
    <input type="radio" name="sex" value="男性">男性
    <input type="radio" name="sex" value="女性">女性<br><br>

    <!-- 種別 -->
    お問い合わせ種別:
    <input type="checkbox" name="cates" value="製品について">製品について
    <input type="checkbox" name="cates" value="サービスについて">サービスについて
    <input type="checkbox" name="cates" value="採用について">採用について
    <input type="checkbox" name="cates" value="その他">その他<br><br>

    <!-- エリア（ここ重要） -->
    住まいエリア:
    <select name="pref">
        <option value="" disabled selected>選択してください</option>
        <option value="北海道">北海道</option>
        <option value="東北">東北</option>
        <option value="関東">関東</option>
        <option value="中部">中部</option>
        <option value="近畿">近畿</option>
        <option value="中国">中国</option>
        <option value="四国">四国</option>
        <option value="九州・沖縄">九州・沖縄</option>
    </select>
    <br><br>

    <!-- メッセージ -->
    メッセージ:<br>
    <textarea name="message" rows="5" cols="40"></textarea><br><br>

    <button type="submit">確認</button>

</form>

</body>
</html>