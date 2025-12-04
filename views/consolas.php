<?php

$nombre_consola = isset($_GET['sec']) ? $_GET['sec'] : FALSE;
$miObjetoConsola = new consola();//-->sin la lase no puedo llamar al metodo
$consola = $miObjetoConsola->get_X_consola($nombre_consola);

//<img src="img/covers/<?=  $comic->getPortada() 

?>
 

 <link rel="stylesheet" href="estilos/estilos2.css">

<h1 class="text-center">Consolas</h1>

<div class="row">
   <?php foreach($consola as $conso){  ?>

    <div class="col-4">
        <div class="card mb-4" style="width: 22rem; background-color:  #cc4279ff; padding:20px">
            <img height="400px" src="<?= $conso->getImagen() ?>" class="card-img-top" alt="">
<!--"img/consolas/-->
            <div class="card-body">
                <p class="fs-6 fw-bold text-danger"></p>
                <h5 class="card-title"></h5>
                <p class="card-text"></p>
            </div>
         
            <p class="text-primary text-dark"> <b><?= $conso->getMarca() ?> : <?= $conso->getDescripcion() ?></b></p>
            <!-- <p class="text-primary"> <b><?= $conso->getDescripcion() ?></b></p>-->
        </div>
    </div>
    
    <?php } ?>

</div>

   