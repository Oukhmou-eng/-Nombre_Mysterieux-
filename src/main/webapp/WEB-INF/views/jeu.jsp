<%@ page contentType="text/html;charset=UTF-8" %>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Nombre mystérieux</title>
    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/style.css">
</head>

<body>

    <h1>Jeu du nombre mystérieux</h1>

    <p>Devinez un nombre entre 1 et 100.</p>

    <!-- Message de comparaison -->
    <p>${sessionScope.jeu.message}</p>

    <!-- Message d'erreur -->
    <p>${requestScope.erreur}</p>

    <!-- Formulaire -->
    <form action="${pageContext.request.contextPath}/jeu"
          method="post">

        <label>Renseignez un nombre :</label>

        <input type="number" name="nombre"
               min="1" max="100" required autofocus>

        <button type="submit">Envoyer</button>

    </form>

    <!-- Nombre de tentatives -->
    <p>Nombre de tentatives :
        ${sessionScope.jeu.tentatives} / 10
    </p>

</body>
</html>