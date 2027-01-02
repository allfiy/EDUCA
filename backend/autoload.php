<?php
// Manual require_once loader: no Composer or runtime class discovery.
foreach ([
    'src/Core/ApiException.php', 'src/Core/Validator.php', 'src/Core/Database.php',
    'src/Core/Request.php', 'src/Core/Response.php', 'src/Core/Router.php',
    'src/Helpers/SessionManager.php',
    'src/Middleware/AuthenticationMiddleware.php',
    'src/Repositories/AuthRepository.php', 'src/Repositories/ProfilRepository.php',
    'src/Repositories/CatatanRepository.php', 'src/Repositories/JadwalRepository.php',
    'src/Repositories/MateriPelajarRepository.php', 'src/Repositories/NotifikasiRepository.php',
    'src/Repositories/LatihanRepository.php', 'src/Repositories/MateriRepository.php',
    'src/Repositories/ForumRepository.php', 'src/Repositories/HealthRepository.php',
    'src/Services/AuthService.php', 'src/Services/ProfilService.php',
    'src/Services/CatatanService.php', 'src/Services/JadwalService.php',
    'src/Services/MateriPelajarService.php', 'src/Services/NotifikasiService.php',
    'src/Services/LatihanService.php', 'src/Services/MateriService.php',
    'src/Services/ForumService.php', 'src/Services/HealthService.php',
    'src/Controllers/AuthController.php', 'src/Controllers/ProfilController.php',
    'src/Controllers/CatatanController.php', 'src/Controllers/JadwalController.php',
    'src/Controllers/MateriPelajarController.php', 'src/Controllers/NotifikasiController.php',
    'src/Controllers/LatihanController.php', 'src/Controllers/MateriController.php',
    'src/Controllers/ForumController.php', 'src/Controllers/HealthController.php',
] as $file) require_once __DIR__ . '/' . $file;
