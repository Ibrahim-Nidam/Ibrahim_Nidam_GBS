# 🩸 Blood Bank Management System : LifeDrop

## 📌 Project Description

This project is a **web application** developed in **Java 17+** using **JEE** for managing blood donors and recipients.  
The system aims to automate and optimize the process of matching donors with recipients based on blood type compatibility and medical urgency.

Key objectives of the application:

* Manage donors with automatic eligibility and availability status
* Manage recipients with priority-based blood requirements
* Automatic matching between compatible donors and recipients
* Track donations and update donor/recipient status accordingly
* Provide user-friendly interfaces for creating, listing, modifying, and deleting donors and recipients

The application follows **SOLID principles**, uses **MVC architecture**, **Repository/Singleton patterns**, and persists data via **JPA/Hibernate** with **PostgresSQL**.

---

## 🔗 Useful Links

* 📂 [GitHub Repository](https://github.com/Ibrahim-Nidam/Ibrahim_Nidam_GBS.git)
* 📝 [Jira Board](https://ibrahimnidam-22.atlassian.net/jira/software/projects/GDBS/boards/133?atlOrigin=eyJpIjoiZDIzNGY2ZDUxMDRmNDI5ZmJlNjg4NTcwODllNDczYmIiLCJwIjoiaiJ9)

---

## 🛠️ Technologies Used

* **Java 17+**
* **JSP + JSTL** for dynamic web pages
* **Servlets** for HTTP request handling
* **JPA/Hibernate** for ORM
* **Collections API & Stream API** (map, filter, reduce, Optional)
* **JUnit** for unit testing
* **CSS / Bootstrap / Tailwind** for UI styling
* **Apache Tomcat** as web server
* **Git & GitHub** for version control
* **Logging** via `java.util.logging` or `SLF4J`

---

## 📂 Project Structure

    sang-bank/
    │
    ├── pom.xml                              # Configuration Maven (dépendances JEE)
    ├── README.md                            # Documentation du projet
    ├── .gitignore                           # Ignore target/, .idea/, *.class, etc.
    ├── .env                           
    │
    ├── src/
    │   ├── main/
    │   │   ├── java/
    │   │   │   └── com/bloodbank/
    │   │   │       │
    │   │   │       ├── controller/          # 🎮 SERVLETS (Couche Contrôleur)
    │   │   │       │   ├── DonorServlet.java
    │   │   │       │   ├── ReceiverServlet.java
    │   │   │       │   └── AssociationServlet.java
    │   │   │       │
    │   │   │       ├── service/             # 💼 LOGIQUE MÉTIER
    │   │   │       │   ├── DonorService.java
    │   │   │       │   ├── ReceiverService.java
    │   │   │       │   ├── MatchingService.java
    │   │   │       │   └── ValidationService.java
    │   │   │       │
    │   │   │       ├── repository/          # 🗄️ ACCÈS BASE DE DONNÉES (DAO)
    │   │   │       │   ├── DonorRepository.java
    │   │   │       │   ├── ReceiverRepository.java
    │   │   │       │   ├── AssociationRepository.java
    │   │   │       │   └── JpaUtil.java
    │   │   │       │
    │   │   │       ├── model/               # 📦 ENTITÉS JPA + ENUMS
    │   │   │       │   ├── User.java
    │   │   │       │   ├── Donor.java
    │   │   │       │   ├── Receiver.java
    │   │   │       │   ├── Association.java
    │   │   │       │   └── enums/
    │   │   │       │       ├── BloodGroup.java
    │   │   │       │       ├── Rhesus.java
    │   │   │       │       ├── DonorStatus.java
    │   │   │       │       ├── MedicalCondition.java
    │   │   │       │       ├── ReceiverPriority.java
    │   │   │       │       ├── ReceiverState.java
    │   │   │       │       └── Sex.java
    │   │   │       │
    │   │   │       └── util/                # 🛠️ UTILITAIRES
    │   │   │           ├── LoggerUtil.java
    │   │   │           ├── CompatibilityUtil.java
    │   │   │           ├── EnvLoader.java
    │   │   │           └── ValidationUtil.java
    │   │   │
    │   │   ├── resources/
    │   │   │   └── META-INF/
    │   │   │       └── persistence.xml      # ⚙️ Configuration JPA/Hibernate
    │   │   │
    │   │   └── webapp/
    │   │       ├── WEB-INF/
    │   │       │   ├── index.jsp            # Page d'accueil / menu navigation
    │   │       │   ├── web.xml              # 🗺️ Configuration Servlets (OBLIGATOIRE)
    │   │       │   └── views/               # 📄 JSP protégées (accès via servlets)
    │   │       │       ├── common/
    │   │       │       │   ├── header.jsp
    │   │       │       │   ├── footer.jsp
    │   │       │       │   └── navbar.jsp
    │   │       │       │
    │   │       │       ├── donor/
    │   │       │       │   ├── form.jsp     # Création + édition donneur
    │   │       │       │   └── list.jsp     # Liste avec actions modifier/supprimer
    │   │       │       │
    │   │       │       ├── receiver/
    │   │       │       │   ├── form.jsp     # Création + édition receveur
    │   │       │       │   └── list.jsp     # Liste triée par priorité
    │   │       │       │
    │   │       │       └── association/
    │   │       │           └── match.jsp    # Interface d'association donneur-receveur
    │   │       │
    │   │       ├── assets/
    │   │       │   ├── css/
    │   │       │   │   └── styles.css       # CSS personnalisé Tailwind
    │   │       │   ├── js/
    │   │       │   │   └── validation.js    # Validation côté client (optionnel)
    │   │       │   └── img/
    │   │       │       └── logo.png
    │   │       │
    │   │       └── index.jsp                # Page d'accueil / menu navigation
    │   │
    │   └── test/
    │       └── java/com/bloodbank/
    │           ├── service/
    │           │   ├── MatchingServiceTest.java      # Test compatibilité sanguine
    │           │   ├── DonorServiceTest.java      # Test donor eligiblity
    │           │   └── ValidationServiceTest.java    # Test critères éligibilité
    │           │
    │           └── util/
    │               ├── JpaUtilTest.java
    │               └── CompatibilityUtilTest.java    # Test matrice compatibilité
    │
    ├── docs/
    │   └── class-diagram.png                # Diagramme de classe UML

---

## ⚙️ Main Features

✅ Create donor and recipient profiles with automatic validation  
✅ Display lists of donors and recipients with associated entities  
✅ Modify and delete donors/recipients  
✅ Automatically determine donor eligibility and availability status  
✅ Automatically determine recipient priority and satisfaction status  
✅ Match compatible donors to recipients based on blood type and availability  
✅ Ensure a donor can give only 1 unit at a time and a recipient receives the required units  
✅ Sort recipients by urgency (CRITICAL → URGENT → NORMAL)  
✅ Display error messages for invalid input or violations of business rules  
✅ Persistence via **JPA/Hibernate + MySQL/PostgresSQL**  
✅ Apply MVC architecture with layered design

---

## 📋 Prerequisites

* **JDK 17+** installed (`java -version`)
* **MySQL or PostgresSQL** installed and accessible
* **Apache Tomcat** installed and configured
* **An IDE** (Eclipse, IntelliJ IDEA, NetBeans)
* **Git** for cloning the project

---

## 🚀 Installation & Running

1. **Clone the GitHub repository:**

   ```bash
   git clone https://github.com/Ibrahim-Nidam/Ibrahim_Nidam_GBS.git
   cd Ibrahim_Nidam_GBS
   ```

2. **Create the database (PostgresSQL example):**

    ```bash
    CREATE DATABASE blood_bank_db;
    ```

3. **Configure environment variables (.env file):**

    ```bash
    DB_URL=jdbc:postgresql://localhost:5432/blood_bank_db
    DB_USER=postgres
    DB_PASSWORD=yourPassword
    DB_DRIVER=org.postgresql.Driver
    ```

4. **Build the project using Maven::**

    ```bash
    mvn clean install
    ```

5. **Deploy the WAR file to Apache Tomcat and start the server:**

    * Copy the generated target/sang-bank.war file into your Tomcat webapps/ folder.
    * Start Tomcat (via IDE or command line).

6. **Access the application via browser:**

    ```bash
    http://localhost:8080/sang-bank
    ```

---

## 🧪 Running Tests

1. **Test Categories :**

| Test Class              | Description                                                       |
|-------------------------|-------------------------------------------------------------------|
| `ValidationServiceTest` | Verifies donor/receiver eligibility rules                         |
| `MatchingServiceTest`   | Validates donor–receiver compatibility                            |
| `CompatibilityUtilTest` | Checks blood type compatibility matrix                            |
| `JpaUtilTest`           | Confirms JPA + Database connection via `persistence.xml` & `.env` |

2. **Run all tests with Maven :**

    ```bash
    mvn test
    ```


---

📊 Class Diagram

![Architecture](docs/architecture.png)

---

📸 Application ScreenShots

![Architecture](docs/MainMenu.png)


![Architecture](docs/WalletList.png)

![Architecture](docs/WalletMenu.png)

![Architecture](docs/TransanctionInMempool.png)


---

✅ Performance Criteria

* Developed strictly with **Java 8+**
* Respect for MVC layered architecture
* Use of Repository & Singleton patterns
* JPA/Hibernate persistence
* Clear, well-commented, and tested code
* Centralized logging
* Full README documentation

---

📅 Project Management

Duration : **06/10/2025 → 14/10/2025** (7 jours)

**utils :**

* GitHub for version control
* Jira for task tracking
* Modality valuation :

    * Technical & client presentation
    * Demonstration of features
    * Q&A session

---

