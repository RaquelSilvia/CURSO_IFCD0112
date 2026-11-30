// Lanzamiento de dados y estadísticas:
// Simula el lanzamiento de dos dados de 6 caras ((int)(Math.random() * 6) + 1) un total de 100 veces usando un bucle for.
// Objetivo: Cuenta y muestra al final cuántas veces salió un "doble" (ambos dados con el mismo número) y cuál fue la suma
// más alta obtenida.

public class LanzarDados {
    public static void main(String[] args) {
        int dado1, dado2, contDoble = 0, sumaMax = 0;
        for(int i = 1; i <= 100; i ++) {
            dado1 = ((int)(Math.random() * 6) + 1);
            dado2 = ((int)(Math.random() * 6) + 1);

            if (dado1 == dado2) {
                contDoble++;
            }
            if ((dado1 + dado2) > sumaMax) {
                sumaMax = dado1 + dado2;
            }
        }
        System.out.println("Dobles: " + contDoble);
        System.out.println("Suma más alta: " + sumaMax);
    }
}