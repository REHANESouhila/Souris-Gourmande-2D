# Souris Gourmande 2D

Une animation interactive développée avec Processing mettant en scène une souris qui se déplace dans un environnement dynamique pour collecter des morceaux de fromage.

## Description

Ce projet est une application graphique interactive où l'utilisateur contrôle une souris (le rongeur) à l'aide du clavier. L'objectif est d'interagir avec des morceaux de fromage qui traversent l'écran de manière cyclique. Le projet démontre l'utilisation des primitives 2D, de la gestion des collisions simples (distances) et des changements d'états dynamiques.

## Fonctionnalités

* **Contrôle au clavier** : Déplacement de la souris avec les touches directionnelles (Haut, Bas, Gauche, Droite).
* **Système de Collision** : Détection de proximité entre la souris et les fromages pour réinitialiser leur position.
* **Effets Dynamiques** :
   * La couleur du corps de la souris change selon sa position sur l'écran.
   * L'œil de la souris devient plus rouge à mesure qu'elle s'approche d'un fromage.
* **Interface Interactive** : Un bouton en haut à droite permet de basculer la couleur du fond (Mode Jour/Nuit).

## Détails Techniques

Le code repose sur plusieurs concepts clés de Processing :
* `dist()` : Utilisé pour calculer la distance entre les objets et gérer les interactions.
* `constrain()` : Pour empêcher la souris de sortir des limites de la fenêtre.
* `colorMode(RGB, distMax...)` : Une gestion avancée de la colorimétrie pour l'effet visuel de l'œil.
