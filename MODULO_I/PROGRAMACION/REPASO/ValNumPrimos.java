// Pide un número entero positivo mayor que 1 al usuario (usa un do-while para obligarle a meter un número válido si introduce uno menor o igual a 1).
// Objetivo: Determina si el número es primo o no.
// Optimización con Math: En lugar de comprobar divisores hasta n - 1, haz que tu bucle solo llegue hasta la raíz cuadrada del número (Math.sqrt(n)).

import java.util.Scanner;

public class ValNumPrimos {
    public static void main(String[] args) {
        Scanner tec = new Scanner(System.in);

        int num;
        
        do {
        System.out.print("Ingresa un número: ");
        num = tec.nextInt();
            if (num <= 1) {
                System.out.println("Error. El número debe ser mayor que 1");
            }
        }
        while (num <= 1);
            // desde 2 hasta num - 1 para no dividir por sí mismo
            int i; // aquí, fuera del for porque luego la usamos en if
            for (i = 2; i < num; i++) { // for (int i = 2; i <= Math.sqrt(n); i++)
                if (num % i == 0) {
                    break;
                }
            }
            if (i == num) {
                System.out.println(num + " es primo");
            } else {
                System.out.println(num + " NO es primo");
            }
        tec.close();
    }    
}
