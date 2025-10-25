<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<fmt:setLocale value="${sessionScope.lang}" />
<fmt:setBundle basename="global" var="globalMsg" />

<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8" />
  <title><fmt:message key="title" bundle="${globalMsg}" /></title>
  <style>
    body { font-family: Arial, sans-serif; margin:0; padding:0;}
    header { background:#f8b6c1; padding:20px; }
    nav { background:#f1f1f1; padding:10px; }
    main { padding:20px; min-height:300px; }
    footer { background:#f1f1f1; padding:10px; text-align:center;}
    .lang { float:right; }
  </style>
</head>
<body>
<header>
    <h1><fmt:message key="header.title" bundle="${globalMsg}" /></h1>
</header>

<nav>
    <hr/>
    <c:url value="/home" var="basePath" />
    <a href="${basePath}/index"><fmt:message key="nav.home" bundle="${globalMsg}" /></a> |
    <a href="${basePath}/about"><fmt:message key="nav.about" bundle="${globalMsg}" /></a> |
    <a href="${basePath}/contact"><fmt:message key="nav.contact" bundle="${globalMsg}" /></a>

    <span class="lang">
        <a href="?lang=en">English</a> |
        <a href="?lang=vi">Tiếng Việt</a>
    </span>
    <hr/>
</nav>

<main>
    <jsp:include page="${view}" />
</main>

<footer>
    <hr/>
    &copy; <fmt:message key="footer" bundle="${globalMsg}" />
</footer>
</body>
</html>
