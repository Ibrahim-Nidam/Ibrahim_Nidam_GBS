<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="fr">
<jsp:include page="/WEB-INF/views/common/header.jsp" />
<jsp:include page="/WEB-INF/views/common/navbar.jsp" />

<!-- Main Content Wrapper -->
<main class="flex-grow">

    <!-- Hero Section -->
    <section class="relative py-24 overflow-hidden">
        <div class="absolute inset-0 bg-gradient-to-br from-rose-100 via-white to-red-50 opacity-70"></div>
        <div class="absolute inset-0" style="background-image: radial-gradient(circle at 20% 50%, rgba(244, 63, 94, 0.1) 0%, transparent 50%), radial-gradient(circle at 80% 80%, rgba(239, 68, 68, 0.1) 0%, transparent 50%);"></div>

        <div class="container mx-auto px-6 relative">
            <div class="text-center max-w-4xl mx-auto">
                <div class="inline-block mb-6 animate-float">
                    <div class="bg-gradient-to-br from-rose-500 to-red-600 w-20 h-20 rounded-2xl flex items-center justify-center text-white text-4xl shadow-2xl transform rotate-3">
                        🩸
                    </div>
                </div>

                <h1 class="text-5xl md:text-6xl font-black mb-6 leading-tight">
                <span class="bg-gradient-to-r from-rose-600 via-red-600 to-rose-600 bg-clip-text text-transparent gradient-animate">
                    Gestion Intelligente
                </span>
                    <br/>
                    <span class="text-gray-800">de Banque de Sang</span>
                </h1>

                <p class="text-xl text-gray-700 mb-10 leading-relaxed font-medium">
                    Une plateforme moderne et intuitive pour connecter donneurs et receveurs,
                    <br/>optimisant chaque chance de sauver une vie.
                </p>

                <div class="flex flex-wrap justify-center gap-4">
                    <a href="${pageContext.request.contextPath}/donor/add"
                       class="group relative px-8 py-4 bg-white text-gray-800 font-bold rounded-full shadow-xl hover:shadow-2xl transition-all duration-300 transform hover:scale-105 border-2 border-rose-200">
                        <span class="relative z-10">➕ Ajouter un Donneur</span>
                    </a>

                    <a href="${pageContext.request.contextPath}/association/match"
                       class="px-8 py-4 bg-gradient-to-r from-green-500 to-emerald-600 text-white font-bold rounded-full shadow-xl hover:shadow-2xl transition-all duration-300 transform hover:scale-105">
                        🔗 Voir les Associations
                    </a>

                    <a href="${pageContext.request.contextPath}/receiver/add"
                       class="px-8 py-4 bg-gradient-to-r from-purple-500 to-pink-600 text-white font-bold rounded-full shadow-xl hover:shadow-2xl transition-all duration-300 transform hover:scale-105">
                        ➕ Ajouter un Receveur
                    </a>
                </div>
            </div>
        </div>
    </section>

    <!-- Stats Section -->
    <section class="py-16 bg-white/50 backdrop-blur-sm">
        <div class="container mx-auto px-6">
            <div class="grid grid-cols-1 md:grid-cols-3 gap-8">
                <div class="text-center group">
                    <div class="inline-block p-6 bg-gradient-to-br from-rose-500 to-red-600 rounded-3xl shadow-lg transform group-hover:scale-110 transition-all duration-300 mb-4">
                        <span class="text-4xl text-white">👥</span>
                    </div>
                    <h3 class="text-3xl font-bold text-gray-800 mb-2">Donneurs</h3>
                    <p class="text-gray-600">Réseau de donneurs volontaires</p>
                </div>

                <div class="text-center group">
                    <div class="inline-block p-6 bg-gradient-to-br from-purple-500 to-pink-600 rounded-3xl shadow-lg transform group-hover:scale-110 transition-all duration-300 mb-4">
                        <span class="text-4xl text-white">🏥</span>
                    </div>
                    <h3 class="text-3xl font-bold text-gray-800 mb-2">Receveurs</h3>
                    <p class="text-gray-600">Patients en attente prioritaire</p>
                </div>

                <div class="text-center group">
                    <div class="inline-block p-6 bg-gradient-to-br from-green-500 to-emerald-600 rounded-3xl shadow-lg transform group-hover:scale-110 transition-all duration-300 mb-4">
                        <span class="text-4xl text-white">🔗</span>
                    </div>
                    <h3 class="text-3xl font-bold text-gray-800 mb-2">Matching</h3>
                    <p class="text-gray-600">Associations automatiques</p>
                </div>
            </div>
        </div>
    </section>

    <!-- Main Cards Section -->
    <div class="container mx-auto px-6 py-16">
        <h2 class="text-4xl font-bold text-center mb-12 text-gray-800">
            Gestion et Consultation
        </h2>

        <div class="grid grid-cols-1 md:grid-cols-2 gap-8 max-w-4xl mx-auto">
            <!-- Card 1: Liste des Donneurs -->
            <a href="${pageContext.request.contextPath}/donor/list"
               class="group relative overflow-hidden rounded-3xl shadow-xl hover:shadow-2xl transition-all duration-500 transform hover:-translate-y-2">
                <div class="absolute inset-0 bg-gradient-to-br from-blue-500 to-indigo-600"></div>
                <div class="absolute inset-0 bg-black opacity-0 group-hover:opacity-10 transition-opacity duration-300"></div>
                <div class="relative p-8 text-white">
                    <div class="text-5xl mb-4 transform group-hover:scale-110 transition-transform duration-300">📋</div>
                    <h3 class="text-2xl font-bold mb-3">Liste des Donneurs</h3>
                    <p class="text-blue-50 leading-relaxed">Consultez et gérez tous les donneurs enregistrés</p>
                    <div class="mt-6 inline-block bg-white/20 px-4 py-2 rounded-full text-sm font-medium">
                        Voir la liste →
                    </div>
                </div>
            </a>

            <!-- Card 2: Liste des Receveurs -->
            <a href="${pageContext.request.contextPath}/receiver/list"
               class="group relative overflow-hidden rounded-3xl shadow-xl hover:shadow-2xl transition-all duration-500 transform hover:-translate-y-2">
                <div class="absolute inset-0 bg-gradient-to-br from-orange-500 to-red-600"></div>
                <div class="absolute inset-0 bg-black opacity-0 group-hover:opacity-10 transition-opacity duration-300"></div>
                <div class="relative p-8 ">
                    <div class="text-5xl mb-4 transform group-hover:scale-110 transition-transform duration-300">📋</div>
                    <h3 class="text-2xl font-bold mb-3">Liste des Receveurs</h3>
                    <p class="text-orange-50 leading-relaxed">Receveurs triés par ordre de priorité médicale</p>
                    <div class="mt-6 inline-block bg-white/20 px-4 py-2 rounded-full text-sm font-medium">
                        Voir la liste →
                    </div>
                </div>
            </a>
        </div>
    </div>

    <!-- CTA Section -->
    <section class="py-20 relative overflow-hidden">
        <div class="absolute inset-0 bg-gradient-to-r from-rose-600 to-red-600"></div>
        <div class="absolute inset-0 opacity-10" style="background-image: url('data:image/svg+xml,%3Csvg width=\'60\' height=\'60\' viewBox=\'0 0 60 60\' xmlns=\'http://www.w3.org/2000/svg\'%3E%3Cg fill=\'none\' fill-rule=\'evenodd\'%3E%3Cg fill=\'%23ffffff\' fill-opacity=\'1\'%3E%3Cpath d=\'M36 34v-4h-2v4h-4v2h4v4h2v-4h4v-2h-4zm0-30V0h-2v4h-4v2h4v4h2V6h4V4h-4zM6 34v-4H4v4H0v2h4v4h2v-4h4v-2H6zM6 4V0H4v4H0v2h4v4h2V6h4V4H6z\'/%3E%3C/g%3E%3C/g%3E%3C/svg%3E');"></div>

        <div class="container mx-auto px-6 relative text-center">
            <h2 class="text-4xl font-bold mb-4">Chaque don compte</h2>
            <p class="text-xl text-rose-100 mb-8 max-w-2xl mx-auto">
                Rejoignez notre communauté de donneurs et receveurs pour faire la différence
            </p>
            <a href="${pageContext.request.contextPath}/donor/add"
               class="inline-block px-10 py-4 bg-white text-red-600 font-bold rounded-full shadow-2xl hover:shadow-3xl transition-all duration-300 transform hover:scale-105">
                Commencer maintenant
            </a>
        </div>
    </section>

</main>

<jsp:include page="/WEB-INF/views/common/footer.jsp" />