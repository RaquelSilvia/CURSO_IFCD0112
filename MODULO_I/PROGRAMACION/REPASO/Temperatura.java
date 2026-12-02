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
        
        System.out.println("Ingresa una temperatura en \u00b0C: ");
        tempCelsius = tec.nextDouble();
        System.out.println("""
            ¿Qué desea hacer?:
            1. Pasar a grados Kelvin
            2. Pasar a grados Fahrenheit
            3. Redondear hacia arrriba y hacia abajo
            Marque número de opción: 
        """);
        opcion = tec.nextInt();
        switch (opcion) {
            case 1:
                System.out.print("")
                
                
                break;
        
            default:
                break;
        }
    }
    
}
