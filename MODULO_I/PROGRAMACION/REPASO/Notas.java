// Pide al usuario una nota con decimales (double, de 0 a 10).
// Objetivo: Primero redondea la nota al entero más cercano usando Math.round(). 
// Después, usa if - else if para mostrar su calificación:
// • Menor que 5: Suspenso
// • 5 o 6: Aprobado
// • 7 u 8: Notable
// • 9 o 10: Sobresaliente
// • Cualquier otro número: Nota no válida

import java.util.Scanner;

public class Notas {
    public static void main(String[] args) {
        Scanner tec = new Scanner(System.in);

        System.out.println("Ingresa la nota con decimales: ");
        double nota = tec.nextDouble();
        double notaRedondeada = Math.round(nota);

        if (notaRedondeada < 0 || notaRedondeada > 10) {
            System.out.println("nota no válida");
        } else if (notaRedondeada < 5) {
            System.out.println("Suspenso");
        } else if (notaRedondeada == 5 || notaRedondeada == 6) {
            System.out.println("Aprobado");
        } else if (notaRedondeada == 7 || notaRedondeada == 8) {
            System.out.println("Notable");
        } else {
            System.out.println("Sobresaliente");
        }
        tec.close();
            
    }
}

    

