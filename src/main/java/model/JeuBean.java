package model;

import java.util.Random;

public class JeuBean {

    private int nombreMystere;
    private int tentatives;
    private String message;
    private boolean gagne;

    // Constructeur
    public JeuBean() {
        nombreMystere = new Random().nextInt(100) + 1;
        tentatives = 0;
        message = "";
        gagne = false;
    }

    // Vérifier le nombre saisi
    public void verifierNombre(int nombre) {

        if (isTermine()) {
            return;
        }

        tentatives++;

        if (nombre == nombreMystere) {
            message = "Félicitations, vous avez gagné !";
            gagne = true;
        } 
        else if (nombre < nombreMystere) {
            message = "Le nombre saisi est trop petit.";
        } 
        else {
            message = "Le nombre saisi est trop grand.";
        }
    }

    // Vérifier si le joueur a gagné
    public boolean isGagne() {
        return gagne;
    }

    // Vérifier si le joueur a perdu
    public boolean isPerdu() {
        return !gagne && tentatives >= 10;
    }

    // Vérifier si la partie est terminée
    public boolean isTermine() {
        return isGagne() || isPerdu();
    }

    // Getters
    public int getNombreMystere() {
        return nombreMystere;
    }

    public int getTentatives() {
        return tentatives;
    }

    public String getMessage() {
        return message;
    }
}