<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<fmt:setBundle basename="home" var="homeMsg" />
<h1><fmt:message key="home.title" bundle="${homeMsg}" /></h1>
<p><fmt:message key="home.welcome" bundle="${homeMsg}" /></p>
