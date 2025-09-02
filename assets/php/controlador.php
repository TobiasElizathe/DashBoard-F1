<?php
if (!empty($_POST["btnIngresar"])) {
    if (empty($_POST["nombre"]) && empty($_POST["clave"])) {
        echo '<div class="alert alert-danger">LOS CAMPOS ESTÁN VACÍOS</div>';
    } else {
        $nombre = $_POST["nombre"];
        $clave = $_POST["clave"];

        // Consulta preparada para evitar inyección SQL
        $stmt = $conexion->prepare("SELECT * FROM usuario WHERE nombre=? AND clave=?");
        $stmt->bind_param("ss", $nombre, $clave);
        $stmt->execute();
        $resultado = $stmt->get_result();

        if ($datos = $resultado->fetch_object()) {
            // Login correcto
            header("Location: inicio.php");
            exit();
        } else {
            echo '<div class="alert alert-danger">ACCESO DENEGADO</div>';
        }

        $stmt->close();
    }
}
?>
