// Pide al usuario un número base (ej. 2) y un exponente límite (ej. 10).
// Objetivo: Muestra por pantalla todas las potencias de esa base desde el exponente 1 hasta el límite usando Math.pow().
// Formato esperado: 2 elevado a 1 = 2, 2 elevado a 2 = 4, etc.


import java.util.Scanner;

public class Potencias {
    public static void main(String[] args) {
        Scanner tec = new Scanner(System.in);

        int base, exponente;

        System.out.println("Ingresa un número positivo: ");    
        base = tec.nextInt();
        System.out.println("Ingresa otro número del 1 al 10: ");
        exponente = tec.nextInt();

        for (int i = 1; i <= exponente; i++) {
            int potencia = (int) Math.pow(base, i);            
            System.out.println(base + " elevado a " + i + " = " + potencia);
        }
    tec.close();
    }
}
    

