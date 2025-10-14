<%@ page contentType="text/html;charset=UTF-8" %>
<nav class="sticky top-0 z-50 backdrop-blur-md bg-white/90 shadow-lg border-b border-rose-100">
    <div class="container mx-auto px-6 py-4">
        <div class="flex justify-between items-center">
            <div class="flex items-center space-x-3 group">
                <div class="relative">
                    <div class="absolute inset-0 bg-gradient-to-r from-rose-500 to-red-600 rounded-full blur-lg opacity-50 group-hover:opacity-75 transition"></div>
                    <div class="relative bg-gradient-to-br from-rose-500 to-red-600 text-white w-12 h-12 rounded-full flex items-center justify-center text-2xl font-bold shadow-lg">
                        🩸
                    </div>
                </div>
                <span class="text-2xl font-bold bg-gradient-to-r from-rose-600 to-red-600 bg-clip-text text-transparent">BloodBank</span>
            </div>

            <ul class="flex space-x-2">
                <li>
                    <a href="${pageContext.request.contextPath}/index.jsp"
                       class="px-5 py-2.5 rounded-full text-gray-700 hover:bg-gradient-to-r hover:from-rose-500 hover:to-red-500 transition-all duration-300 font-medium hover:shadow-lg hover:scale-105 transform">
                        Accueil
                    </a>
                </li>
                <li>
                    <a href="${pageContext.request.contextPath}/donor/list"
                       class="px-5 py-2.5 rounded-full text-gray-700 hover:bg-gradient-to-r hover:from-rose-500 hover:to-red-500 transition-all duration-300 font-medium hover:shadow-lg hover:scale-105 transform">
                        Donneurs
                    </a>
                </li>
                <li>
                    <a href="${pageContext.request.contextPath}/receiver/list"
                       class="px-5 py-2.5 rounded-full text-gray-700 hover:bg-gradient-to-r hover:from-rose-500 hover:to-red-500 transition-all duration-300 font-medium hover:shadow-lg hover:scale-105 transform">
                        Receveurs
                    </a>
                </li>
                <li>
                    <a href="${pageContext.request.contextPath}/association/match"
                       class="px-5 py-2.5 rounded-full bg-gradient-to-r from-rose-500 to-red-600 transition-all duration-300 font-medium shadow-lg hover:shadow-xl hover:scale-105 transform">
                        Associations
                    </a>
                </li>
            </ul>
        </div>
    </div>
</nav>