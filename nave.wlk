import pasajeros.*
object nave{
    const pasajeros = []

    method subirA(pasajero){
        pasajeros.add(pasajero)
    }

    method bajarA(pasajero){
        pasajeros.remove(pasajero)
    }

    method cantidadPasajeros(){
        return pasajeros.size()
    }

    method pasajeroMayorVitalidad(){
        return pasajeros.max({ pasajeros => pasajeros.vitalidad() })
    }

    method pasajeroMenorVitalidad(){
        return pasajeros.min({ pasajeros => pasajeros.vitalidad() })
    }

    method estaEquilibrada(){
        self.pasajeroMayorVitalidad().vitalidad() <=
        self.pasajeroMenorVitalidad().vitalidad() * 2
    }

    method estaElegidoEnNave(){
        return pasajeros.any({ pasajero => pasajero.esElElegido() })
    }

    method chocar(){
        pasajeros.forEach({ pasajero => pasajero.salta()}) //UNO X UNO
        pasajeros.forEach({ pasajero => pasajero.bajar()})
    }

    method acelera(){
        pasajeros.forEach({ pasajero => if(not pasajero.esElElegido()) pasajero.salta()})
    }

    method pasajerosValiosos(){
        return pasajeros.filter({pasajeros => pasajeros.vitalidad() > 5})
    }

    method hayAlgunoAlHorno(){
        return pasajeros.any({pasajeros => pasajeros.vitalidad() == 8})
    }

    method todosPuedenEnfrentarAgente(){
        pasajeros.all({pasajeros => pasajeros.vitalidad() > 2})
    }

    method vitalidadPromedio(){
        return pasajeros.average({pasajeros => pasajeros.vitalidad()}) //INCOMPLETO
    }

    method cuantosTienenVitalidadPar(){
        pasajeros.count({pasajeros => pasajeros.vitalidad().even()})
    }

    method simulacro(){
        pasajeros.forEach({pasajeros => pasajeros.saltar()
                                        pasajeros.saltar()
                                        pasajeros.saltar()})
    }

    method laVitalidadDeTodos(){
        return pasajeros.map({pasajeros => pasajeros.vitalidad()})
    }

    method deMenorAMayor(){
        return pasajeros.sortBy({ pasajero1 , pasajero2 =>
                                  pasajero1.vitalidad() <
                                  pasajero2.vitalidad() })
    }


}