import java.util.Scanner;

public class MenuTablas {
    public static void main(String[] args) {
        Scanner sc = new Scanner(System.in);
        int opcion;

        do {
            System.out.println("\n--- MENÚ ---");
            System.out.println("1. Ver tabla de multiplicar");
            System.out.println("2. Salir");
            System.out.print("Elige una opción: ");
            opcion = sc.nextInt();

            if (opcion == 1) {
                int num;
                // Bucle interior para validar el rango
                do {
                    System.out.print("Introduce un número del 1 al 10: ");
                    num = sc.nextInt();
                } while (num < 1 || num > 10);

                // Bucle for dentro del do-while para imprimir la tabla
                for (int i = 1; i <= 10; i++) {
                    System.out.println(num + " x " + i + " = " + (num * i));
                }
            } else if (opcion != 2) {
                System.out.println("Opción no válida.");
            }

        } while (opcion != 2);

        System.out.println("Programa finalizado.");
        sc.close();
    }
}
