<%@ page contentType="text/html;charset=UTF-8" %>
<nav class="bg-red-600 text-white p-4 shadow-lg">
    <div class="container mx-auto flex justify-between items-center">
        <div class="flex items-center space-x-3">
            <span class="text-2xl font-bold">🩸 Banque de Sang</span>
        </div>
        <ul class="flex space-x-6">
            <li><a href="${pageContext.request.contextPath}/index.jsp" class="hover:text-red-200 transition">Accueil</a></li>
            <li><a href="${pageContext.request.contextPath}/donor/list" class="hover:text-red-200 transition">Donneurs</a></li>
            <li><a href="${pageContext.request.contextPath}/receiver/list" class="hover:text-red-200 transition">Receveurs</a></li>
            <li><a href="${pageContext.request.contextPath}/association/match" class="hover:text-red-200 transition">Associations</a></li>
        </ul>
    </div>
</nav>
<hr/>