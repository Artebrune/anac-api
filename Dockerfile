# Utilise une image de base Java 17
FROM eclipse-temurin:17-jdk-alpine

# Définit le répertoire de travail
WORKDIR /app

# Copie les fichiers Maven wrapper et pom.xml
COPY mvnw .
COPY .mvn .mvn
COPY pom.xml .

# Donne les permissions d'exécution au wrapper Maven
RUN chmod +x ./mvnw

# Télécharge les dépendances (cache layer)
RUN ./mvnw dependency:go-offline -B

# Copie le code source
COPY src ./src

# Build l'application
RUN ./mvnw clean package -DskipTests

# Copie le JAR avec un nom fixe pour faciliter l'exécution
RUN cp target/anac-api-*.jar app.jar || cp target/*.jar app.jar

# Expose le port sur lequel l'application écoute
EXPOSE 8080

# Commande pour exécuter l'application
ENTRYPOINT ["java", "-jar", "app.jar"]

