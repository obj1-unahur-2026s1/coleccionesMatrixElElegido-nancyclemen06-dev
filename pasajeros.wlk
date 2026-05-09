import nave.nave

//NO PONER METODOS UNICOS
object neo {
    var energia = 100

    method esElElegido(){
        return true
    }

    method saltar(){
        energia / 2
    }

    method vitalidad(){
        return (energia * 0.10.round()).max(0)
    }

    method subirA(){
        nave.subirA(self)
    }

    method bajarA(){
        nave.bajarA(self)
    }

}

object morfeo {
    var vitalidad = 8
    var estaCansado = false

    method esElElegido(){
        return false
    }

    method saltar(){
        estaCansado == not estaCansado
        vitalidad -= 1
    }

    method vitalidad(){
        return vitalidad
    }

    method subirA(){
        nave.subirA(self)
    }

    method bajarA(){
        nave.bajarA(self)
    }


    
}

object trinity {

    method esElElegido(){
        return false
    }

    method saltar(){

    }

    method vitalidad(){
        return 0
    }

    method subirA(){
        nave.subirA(self)
    }

    method bajarA(){
        nave.bajarA(self)
    }
}