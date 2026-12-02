// Pide al usuario una temperatura en grados Celsius (double) y muéstrale un menú con switch:
// 1. Pasar a Kelvin (celsius + 273.15)
// 2. Pasar a Fahrenheit ((celsius * 9 / 5) + 32)
// 3. Redondear hacia arriba (Math.ceil()) y hacia abajo (Math.floor())
// default: Opción incorrecta.

import java.util.Scanner;

public class Temperatura {
    public static void main(String[] args) {
        Scanner tec = new Scanner(System.in);

        double tempCelsius;
        int opcion;
        
        System.out.print("Ingresa una temperatura en \u00b0C: ");
        tempCelsius = tec.nextDouble();
        
        do {
            System.out.print("""
                ¿Qué desea hacer?:
                1. Pasar a grados Kelvin
                2. Pasar a grados Fahrenheit
                3. Redondear hacia arrriba y hacia abajo
                Marque número de opción:\s""");
            opcion = tec.nextInt();
            switch (opcion) {
                case 1:
                    System.out.println("Grados Kelvin: " + (tempCelsius + 273.15));
                    break;
                case 2:
                    System.out.println("Grados Fahrenheit: " + ((tempCelsius * 9 / 5) + 32));
                    break;
                case 3:
                    System.out.println("Redondeo hacia arriba: " + Math.ceil(tempCelsius));
                    System.out.println("Redondeo hacia abajo: " + Math.floor(tempCelsius));
                    break;
                default:
                    System.out.println("opcion incorrecta");
                    break;
            }
        } while (opcion < 1 || opcion > 3);
        tec.close();
    }
}
