object pepita {
  var energia = 100
  
  method volar(metros) {
    energia = energia - 10 - self.caloriasGastada(metros)
  }

  method caloriasGastada(_metros) {
    return _metros / 10
  }
  
  method descansar() {
    energia = energia + 10
  }

  method cansada() {
    return energia < 30
  }

  method comer(alimento) {
    energia = energia + alimento.calorias()
  }
}

object alpiste {
  method calorias(){
    return 25
  }
}

object manzana {
  const base = 20
  var madurez = 1

  method madurar() {
    madurez = madurez + 1
  }
  method calorias() {
    return base * self.multiplicador()
  }
  method multiplicador() { 
    return if (madurez < 3) madurez else 0
  }
}

object pepon {
  var energia = 30

  method comer(alimento){
    energia = energia + alimento.calorias() / 2
  }
  method volar(distancia){
    energia = energia - 20 - self.joulesGastados(distancia)
  }

  method joulesGastados(_distancia) {
    return 2*_distancia
  }

  method cansada(){
    return energia < 34
  }
}


object rebeca {
  var ave = pepita
  var cantidad = 0

  method ave(_ave){
    ave = _ave
    cantidad = 0
  }

  method mascota(){
    return ave
  }

  method alimentar(alimento){
    ave.comer(alimento)
    cantidad = cantidad + 1
  }

  method cenas(){
    return cantidad
  }
}

/*
1) En pepita:
Los métodos de consulta son: cansada
Los métodos de acción/órden: volar, descansar, comer

En alpiste:
Solo tiene un método de consulta que son sus calorías

En manzana:
Los métodos de consulta son: calorías y _multiplicador ya que no modifica el comportamiento del objeto
Los métodos de acción: madurar

En pepon:
Los métodos de acción: comer y volar
Único método de consulta: cansada

En rebeca:
Los métodos de acción: ave y alimentar ya que modifica los estados del objeto
Los métodos de consulta son: mascota y cenas

2)

*El mensaje polimórfico es comer, dependiendo que alimento recibe como parámetro modifica su estado, pero el mensaje es el mismo que es comer. Lo envía el tipo que es alimento, en este caso alpiste y manzana pero podría haber más objetos alimento con el mensaje comer
*El tipo sería alimento
*Los objetos que implementan ese tipo en este ejercicio es alpiste y manzana pero podría haber más tipos alimentos como banana con el método comer(), con un mensaje que modifica el estado dependiendo las calorias de la banana
*/