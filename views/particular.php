<?php


// ASUMIMOS QUE EN ESTE ARCHIVO YA SE INCLUYERON LAS CLASES NECESARIAS
// Por ejemplo:
 require_once "class/Conexion.php";
 require_once "class/Categorias.php"; 
 require_once "class/Producto.php"; 

// 1. Obtener el ID del producto
$id = isset($_GET['id']) ? (int)$_GET['id'] : 1; //le doy un valos prededeterminado de uno al get id

// 2. Inicializar la clase Producto y obtener el OBJETO Producto
$miProducto = new Producto();

$retroJuego = $miProducto->producto_x_id($id);
?>

 <link rel="stylesheet" href="estilos/estilos2.css">

<div class="row">
    <?php if ($retroJuego) { ?>
        <h1 class="text-center my-5"><?= $retroJuego->getTitulo() ?></h1>

        <div class="col">
            <div class="card mb-3" style="background-color: #cc4279ff; padding:20px">
                <div class="row g-0">
                    <div class="col-md-4">
         
          
                            <img height="400px" src="img/<?= $retroJuego->getNombreCategoria() ?>/<?= $retroJuego->getPortada() ?>">
                            

                </div>
                    <div class="col-md-8">
                        <div class="card-body">

                            <h5 class="card-title fs-2 text-white"><?= $retroJuego->getTitulo() ?></h5>
                            <p class="card-text"><?= $retroJuego->getBajada() ?></p>
                            <p class="card-text"> <span class="fw-bold">Consola:</span> <?= $retroJuego->getConsola() ?> </p>
                            
                            <p class="card-text"><span class="fw-bold">Categoría:</span> <?= $retroJuego->getNombreCategoria() ?></p>
                            
                            <p class="card-text">#<?= $retroJuego->getTitulo() ?></p>
                        </div>

                        <h2 class="text-center">Puntuación:</h2>    

                        <div class="d-flex justify-content-center">

                            <div style="width:50px;height: 50px;" class="col-3 bg-success rounded-circle d-flex justify-content-center align-items-center">
                                <p class="fs-4 fw-bold p-5 text-white"><?= $retroJuego->getPuntuacion() ?></p>
                            </div>

                        </div>

                        <div class="card-body">
                            <a href="index.php?sec=contacto" class="btn btn-danger w-100 fw-bold">Consultar</a>
                        </div>
                    </div>
                </div>
            </div>
        </div>

    <?php } else { ?>
        <h2 class="text-center m-5 text-danger">No se encontró el retrojuego deseado</h2>
    <?php } ?>


 <!--    alt="<?= $retroJuego->getTitulo() ?>">-->

</div>