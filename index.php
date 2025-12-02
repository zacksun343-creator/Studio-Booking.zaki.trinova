<?php session_start(); ?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Studio Booking | Welcome</title>
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600;700&display=swap');

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Poppins', sans-serif;
            overflow: hidden;
        }

        /* Video Background */
        .video-bg {
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            object-fit: cover;
            z-index: -2;
            filter: brightness(35%) blur(1px);
        }

        /* Gradient overlay */
        .overlay {
            position: fixed;
            width: 100%;
            height: 100%;
            background: radial-gradient(circle at center, rgba(150, 0, 255, 0.4), rgba(0, 0, 0, 0.9));
            z-index: -1;
        }

        /* Content */
        .content {
            height: 100vh;
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            text-align: center;
            color: white;
            padding: 20px;
            animation: fadeIn 1.5s ease-out;
        }

        h1 {
            font-size: 70px;
            font-weight: 700;
            color: #ffffff;
            text-shadow: 0 0 20px #a855ff, 0 0 40px #7926ff;
            letter-spacing: 3px;
        }

        p {
            margin-top: 15px;
            font-size: 22px;
            max-width: 650px;
            color: #e8e8e8;
            opacity: 0.85;
        }

        /* Neon Button */
        .btn {
            margin-top: 40px;
            padding: 14px 40px;
            text-decoration: none;
            font-size: 20px;
            color: white;
            border: 2px solid #a855ff;
            border-radius: 40px;
            background: rgba(150, 0, 255, 0.3);
            backdrop-filter: blur(4px);
            transition: 0.25s;
            box-shadow: 0 0 10px #a855ff;
        }

        .btn:hover {
            background: #a855ff;
            box-shadow: 0 0 20px #c084fc, 0 0 40px #a855ff;
        }

        /* Equalizer Bars */
        .equalizer {
            position: absolute;
            bottom: 40px;
            display: flex;
            gap: 8px;
        }

        .bar {
            width: 10px;
            height: 30px;
            background: #c084fc;
            box-shadow: 0 0 10px #a855ff;
            animation: bounce 1s infinite ease-in-out alternate;
            border-radius: 4px;
        }

        .bar:nth-child(2) { animation-delay: 0.2s; }
        .bar:nth-child(3) { animation-delay: 0.4s; }
        .bar:nth-child(4) { animation-delay: 0.6s; }
        .bar:nth-child(5) { animation-delay: 0.8s; }

        @keyframes bounce {
            from { height: 20px; }
            to { height: 80px; }
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }

    </style>
</head>

<body>

<!-- Video Background -->
<video autoplay muted loop class="video-bg">
    <source src="https://cdn.pixabay.com/vimeo/489580758/studio-62022.mp4?width=1280&hash=528dc782f09e57adcab3917b6cf47988d295b8f6" type="video/mp4">
</video>

<div class="overlay"></div>

<!-- Content -->
<div class="content">
    <h1>Studio Booking</h1>
    <p>Rasakan pengalaman pemesanan studio musik yang modern, cepat, dan nyaman dengan suasana profesional.</p>

    <a href="pages/login.php" class="btn">Masuk ke Dashboard</a>

    <!-- Equalizer -->
    <div class="equalizer">
        <div class="bar"></div>
        <div class="bar"></div>
        <div class="bar"></div>
        <div class="bar"></div>
        <div class="bar"></div>
    </div>
</div>

</body>
</html>
