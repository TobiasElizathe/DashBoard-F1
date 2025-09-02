<script>
    function sortTable(tableId, columnIndex) {
    const table = document.getElementById(tableId);
    const rows = Array.from(table.rows).slice(1); // Obtener filas sin el encabezado
    let ascending = true; // Dirección de orden (inicia en ascendente)

    // Detectar si la tabla ya está ordenada ascendentemente
    if (table.getAttribute("data-sort-column") == columnIndex && table.getAttribute("data-sort-order") == "asc") {
        ascending = false; // Cambiar a descendente
    }

    // Ordenar las filas según el valor de la columna
    rows.sort((rowA, rowB) => {
        const cellA = rowA.cells[columnIndex].innerText.trim();
        const cellB = rowB.cells[columnIndex].innerText.trim();

        // Si es un número, convertir y comparar
        if (!isNaN(cellA) && !isNaN(cellB)) {
            return ascending ? parseFloat(cellA) - parseFloat(cellB) : parseFloat(cellB) - parseFloat(cellA);
        } else {
            // Si es texto, comparar lexicográficamente
            return ascending ? cellA.localeCompare(cellB) : cellB.localeCompare(cellA);
        }
    });

    // Eliminar las filas actuales de la tabla y reordenarlas
    rows.forEach(row => table.tBodies[0].appendChild(row));

    // Aplicar colores a las filas ordenadas
    applyColors(rows, columnIndex);

    // Guardar el estado de la ordenación
    table.setAttribute("data-sort-column", columnIndex);
    table.setAttribute("data-sort-order", ascending ? "asc" : "desc");
}

function applyColors(rows, columnIndex) {
    const isNumericColumn = !isNaN(rows[0].cells[columnIndex].innerText.trim());

    rows.forEach((row, i) => {
        const currentValue = row.cells[columnIndex].innerText.trim();
        const previousValue = i > 0 ? rows[i - 1].cells[columnIndex].innerText.trim() : null;

        // Limpiar colores anteriores
        row.style.backgroundColor = '';

        if (isNumericColumn && previousValue !== null) {
            const currentNum = parseFloat(currentValue);
            const prevNum = parseFloat(previousValue);

            // Comparar solo con el valor de la fila anterior
            if (currentNum > prevNum) {
                row.style.backgroundColor = 'lightgreen'; // Mayor que el valor anterior
            } else if (currentNum < prevNum) {
                row.style.backgroundColor = 'lightcoral'; // Menor que el valor anterior
            }
        }
    });
}



</script>




<?php
include("conexion_bdF1.php");



$driverQuery = $conexion->query("
    SELECT p.id_piloto, p.nombre, e.nombre_equipo, r.puntos_personales, p.podios, p.poles, p.posicion_promedio
    FROM Pilotos p
    JOIN EquipoPiloto ep ON p.id_piloto = ep.id_piloto
    JOIN Equipos e ON ep.id_equipo = e.id_equipo
    LEFT JOIN Rendimiento r ON p.id_piloto = r.id_piloto
    ORDER BY p.nombre
");

// Check if the query was successful
if (!$driverQuery) {
        die("Query failed: " . $conexion->error);
    }

// Fetch data into an associative array
$drivers = $driverQuery->fetch_all(MYSQLI_ASSOC);

$gpStatsAll = [];
for ($id_gp = 1; $id_gp <= 3; $id_gp++) {
    $gpQuery = $conexion->query("
        SELECT g.nombre_gp, p.nombre AS piloto, e.nombre_equipo, eg.lap_rapida, eg.tiempo_carrera, eg.posicion
        FROM estadisticasgp eg
        JOIN granpremios g ON eg.id_gp = g.id_gp
        JOIN Pilotos p ON eg.id_piloto = p.id_piloto
        JOIN EquipoPiloto ep ON p.id_piloto = ep.id_piloto
        JOIN Equipos e ON ep.id_equipo = e.id_equipo
        WHERE eg.id_gp = $id_gp
        ORDER BY eg.posicion ASC
    ");
    
    // Verificar si la consulta fue exitosa
    if (!$gpQuery) {
        die("Query failed: " . $conexion->error);
    }

    // Guardar los datos de cada GP en el array
    $gpStatsAll[$id_gp] = $gpQuery->fetch_all(MYSQLI_ASSOC);
}



// Fetch team performance
$teamQuery = $conexion->query("
    SELECT e.nombre_equipo AS Equipo, SUM(r.puntos_personales) AS Total_Puntos_Equipo
    FROM Equipos e
    JOIN EquipoPiloto ep ON e.id_equipo = ep.id_equipo
    JOIN Pilotos p ON ep.id_piloto = p.id_piloto
    JOIN Rendimiento r ON p.id_piloto = r.id_piloto
    GROUP BY e.nombre_equipo
    ORDER BY Total_Puntos_Equipo DESC
");


// Check if the query was successful
if (!$teamQuery) {
    die("Query failed: " . $conexion->error);
}



// Fetch data into an associative array
$teams = $teamQuery->fetch_all(MYSQLI_ASSOC);

// Close the connection
$conexion->close();
?>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta name="description" content="Tablero de F1">
    <meta name="keywords" content="F1">
    <title>F1 Dashboard</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="../css/stylesF1.css">
</head>
<body>
    <!-- Sección de logo de F1 -->
    <div class="logo">
        <img src="../images/logo-F1.png" alt="Logo F1" style="width: 150px; margin-bottom: 20px;">
    </div>

    <div class="container">
        <h1 class="mt-4">Formula 1 Dashboard</h1>
        <h2>Driver Performance (2023)</h2>

        <!-- Tabla de desempeño de pilotos -->
        <table class="table table-bordered" id="tablePilotos">
    <thead>
        <tr>
            <th onclick="sortTable('tablePilotos', 0)">Nombre del Piloto</th>
            <th onclick="sortTable('tablePilotos', 1)">Equipo</th>
            <th onclick="sortTable('tablePilotos', 2)">Puntos Personales</th>
            <th onclick="sortTable('tablePilotos', 3)">Podios</th>
            <th onclick="sortTable('tablePilotos', 4)">Poles</th>
            <th onclick="sortTable('tablePilotos', 5)">Posición Promedio</th>
        </tr>
    </thead>
    <tbody>
        <?php foreach ($drivers as $driver): ?>
            <tr>
                <td><?= htmlspecialchars($driver['nombre']) ?></td>
                <td><?= htmlspecialchars($driver['nombre_equipo']) ?></td>
                <td><?= htmlspecialchars($driver['puntos_personales']) ?></td>
                <td><?= htmlspecialchars($driver['podios']) ?></td>
                <td><?= htmlspecialchars($driver['poles']) ?></td>
                <td><?= htmlspecialchars($driver['posicion_promedio']) ?></td>
            </tr>
        <?php endforeach; ?>
    </tbody>
</table>
        <?php foreach ($gpStatsAll as $id_gp => $gpStats): ?>
            <h2>Estadísticas del Gran Premio - <?= htmlspecialchars($gpStats[0]['nombre_gp']) ?></h2>
            <div class="baku" style="text-align: center;">
                <img src="../images/<?= $id_gp ?>.png" alt="<?= htmlspecialchars($gpStats[0]['nombre_gp']) ?>" style="width: 500px; margin-bottom: 20px;">
            </div>
            <table id="gpStatsTable_<?= $id_gp ?>" class="table table-bordered">
                <thead>
                    <tr>
                        <th onclick="sortTable('gpStatsTable_<?= $id_gp ?>', 0)">Piloto</th>
                        <th onclick="sortTable('gpStatsTable_<?= $id_gp ?>', 1)">Equipo</th>
                        <th onclick="sortTable('gpStatsTable_<?= $id_gp ?>', 2)">Vuelta Rápida</th>
                        <th onclick="sortTable('gpStatsTable_<?= $id_gp ?>', 3)">Tiempo de Carrera</th>
                        <th onclick="sortTable('gpStatsTable_<?= $id_gp ?>', 4)">Posición</th>
                    </tr>
                </thead>
                <tbody>
                    <?php foreach ($gpStats as $row): ?>
                        <tr>
                            <td><?= htmlspecialchars($row['piloto']) ?></td>
                            <td><?= htmlspecialchars($row['nombre_equipo']) ?></td>
                            <td><?= htmlspecialchars($row['lap_rapida']) ?></td>
                            <td><?= htmlspecialchars($row['tiempo_carrera']) ?></td>
                            <td><?= htmlspecialchars($row['posicion']) ?></td>
                        </tr>
                    <?php endforeach; ?>
                </tbody>
            </table>
        <?php endforeach; ?>
        <!-- Gráfico de puntos por equipo -->
        <h2>Team Performance</h2>
        <canvas id="teamPointsChart" width="400" height="200"></canvas>

        <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
        <script>
            const teamNames = <?= json_encode(array_column($teams, 'Equipo')) ?>;
            const teamPoints = <?= json_encode(array_column($teams, 'Total_Puntos_Equipo')) ?>;

            const teamPointsChart = new Chart(document.getElementById('teamPointsChart'), {
                type: 'bar',
                data: {
                    labels: teamNames,
                    datasets: [{
                        label: 'Team Points',
                        data: teamPoints,
                        backgroundColor: 'rgba(255, 99, 132, 0.2)',
                        borderColor: 'rgba(255, 99, 132, 1)',
                        borderWidth: 1
                    }]
                },
                options: {
                    scales: {
                        y: {
                            beginAtZero: true
                        }
                    }
                }
            });
        </script>
    </div>
</body>
</html>
