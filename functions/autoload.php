<?php 

/*
session_start();

function autoloadClases($nombreClase){

    /* Ruta Absoluta, variable Magica DIR -> carpeta base donde estoy ejecutando *

    $archivoClase = __DIR__ . "/../classes/". $nombreClase . ".php" ;
   


    if(file_exists($archivoClase)){
        require_once $archivoClase;
    }
  

}


spl_autoload_register('autoloadClases');

*/




// functions/autoload.php

// (Opcional en dev) Mostrar errores
// ini_set('display_errors', 1);
// error_reporting(E_ALL);

// Iniciar sesión si no está iniciada
if (session_status() === PHP_SESSION_NONE) {
    session_start();
}

// Autoload: busca en carpetas conocidas y soporta variantes de nombre
spl_autoload_register(function ($class) {
    // Directorio base del proyecto (uno arriba de functions/)
    $baseDir = __DIR__ . '/../';

    // Carpetas donde buscar clases
    $paths = [
        $baseDir . 'class/',
        $baseDir . 'models/',
        $baseDir . 'lib/',
    ];

    // Candidatos de nombres de archivo
    $candidates = [
        $class . '.php',
        ucfirst($class) . '.php',
        strtolower($class) . '.php',
    ];

    foreach ($paths as $path) {
        foreach ($candidates as $file) {
            $full = $path . $file;
            if (file_exists($full)) {
                require_once $full;
                return;
            }
        }
    }

    // opcional: registrar en log que no encontró la clase
    // error_log("Autoload: no se encontró la clase $class");
});











?>