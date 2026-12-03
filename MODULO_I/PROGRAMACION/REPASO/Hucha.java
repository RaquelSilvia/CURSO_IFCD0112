// Pide al usuario cuánto dinero quiere ahorrar en total (double objetivo).
// Objetivo: Usa un bucle while que se repita mientras el dinero ahorrado sea menor que el objetivo (ahorrado < objetivo).
// Dentro del bucle: En cada vuelta, pídele cuánto dinero mete hoy en la hucha, súmalo al total ahorrado (ahorrado += ingreso;) y suma 1 a un contador de días (dias++;).
// Al salir del bucle: Muestra cuántos días tardó en conseguirlo y cuánto dinero le sobró por encima del objetivo (puedes usar Math.abs(ahorrado - objetivo)).

import java.util.Scanner;

public class Hucha {
    public static void main(String[] args) {
        Scanner tec = new Scanner(System.in);

        double ahorrado = 0, objetivo = 0, ingreso = 0;
        int contDias = 0;

        System.out.print("¿Cuánto dinero quieres ahorrar?: ");
        objetivo = tec.nextDouble();
        while (ahorrado < objetivo) {
            System.out.println("¿Cuánto dinero quieres meter hoy?: ");
            ingreso = tec.nextDouble();
            ahorrado += ingreso;
            contDias++;            
        }
        System.out.println("Has tardado " + contDias + " en alcanzar el objetivo.");
        System.out.println("Te ha sobrado " + Math.round((ahorrado - objetivo) * 100) / 100+ " €");
        tec.close();
    }
}
