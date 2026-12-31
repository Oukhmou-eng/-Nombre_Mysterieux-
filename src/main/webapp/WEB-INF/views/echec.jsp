<%@ page contentType="text/html;charset=UTF-8" %>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Échec</title>
    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/style.css">
</head>

<body>

    <h1>Vous avez perdu ! ❌❌ </h1>

    <p>Vous avez épuisé toutes vos tentatives.</p>

    <p>Le nombre mystérieux était :
        ${sessionScope.jeu.nombreMystere}
    </p>

    <p>Nombre de tentatives :
        ${sessionScope.jeu.tentatives} / 10
    </p>

    <form action="${pageContext.request.contextPath}/jeu"
          method="get">

        <button type="submit">Rejouer</button>

    </form>

</body>
</html>