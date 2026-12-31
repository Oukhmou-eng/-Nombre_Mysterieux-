<%@ page contentType="text/html;charset=UTF-8" %>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Félicitations</title>
    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/style.css">
</head>

<body>

    <h1>Félicitations ! ✅✅</h1>

    <p>Vous avez trouvé le nombre mystérieux.</p>

    <p>Nombre mystérieux :
        ${sessionScope.jeu.nombreMystere}
    </p>

    <p>Nombre de tentatives :
        ${sessionScope.jeu.tentatives}
    </p>

    <form action="${pageContext.request.contextPath}/jeu"
          method="get">

        <button type="submit">Rejouer</button>

    </form>

</body>
</html>