<?php
if(!empty($_POST["btnIngresar"])){
    if(empty($_POST["nombre"])and empty($_POST["clave"])){
        echo'<div class="alert alert-danger"> LOS CAMPOS ESTAN VACIOS </div>';
    }else{
       $nombre=$_POST["nombre"];
       $clave=$_POST["clave"];
       $sql=$conexion->query("select * from usuario where nombre='$nombre' and clave='$clave'");
       if($datos=$sql->fetch_object()){
        //die("Redirigiendo..."); 
        header("location: inicio.php");
        exit();
       }else{
        echo'<div class="alert alert-danger">ACCESO DENEGADO</div>';
       }
    }
}
?>

