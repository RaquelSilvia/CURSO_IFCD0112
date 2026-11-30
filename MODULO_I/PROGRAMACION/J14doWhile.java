// Combinando el Ej14 de la Hoja02

import java.util.Scanner;

<<<<<<< HEAD
public class J14doWhile {
=======
public class J14DoWhile {
>>>>>>> 332d30cde242c93ab6bf2f6ea1376a6e497c3368
    public static void main(String[] arg) {
        Scanner tec = new Scanner(System.in);

        int n;
        do {
            System.out.print("Ingrese número positivo: ");
            n = tec.nextInt();
        } while (n < 0); // El do, en do-while ("repetir...mientras") se ejecutará al menos una vez.

        for (int i = n; i > 0; i--) {
            System.out.print(i + ", ");
        }
        System.out.println(0); // para que no continúe con la coma
    
    } 
}