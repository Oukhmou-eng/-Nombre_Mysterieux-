<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="fr">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Nombre Mystère - Accueil</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
  <main class="carte">
    <h1>🎯 Nombre Mystère</h1>
    <p class="sous-titre">Devinez le nombre caché et battez le record du moins de tentatives !</p>

    <ul class="regles">
      <li>Le jeu tire un nombre au hasard entre <strong>1 et 100</strong>.</li>
      <li>Vous disposez de <strong>10 tentatives</strong> pour le trouver.</li>
      <li>À chaque essai, le jeu vous indique si le nombre mystère est <strong>plus grand</strong> ou <strong>plus petit</strong>.</li>
    </ul>

    <div class="actions">
      <a class="bouton" href="${pageContext.request.contextPath}/jeu">Commencer une partie</a>
    </div>
  </main>
</body>
</html>
