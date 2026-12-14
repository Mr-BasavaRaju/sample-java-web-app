
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html>
<head>
    <title>AWS & DevOps | Welcome</title>

    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: "Segoe UI", Arial, sans-serif;
        }

        body {
            height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            overflow: hidden;

            background: linear-gradient(
                -45deg,
                #141e30,
                #243b55,
                #512da8,
                #ff6b35
            );

            background-size: 400% 400%;
            animation: gradient 10s ease infinite;
        }

        @keyframes gradient {
            0% { background-position: 0% 50%; }
            50% { background-position: 100% 50%; }
            100% { background-position: 0% 50%; }
        }

        .circle {
            position: absolute;
            border-radius: 50%;
            background: rgba(255,255,255,0.1);
            animation: float 6s infinite ease-in-out;
        }

        .circle.one {
            width: 200px;
            height: 200px;
            top: 10%;
            left: 12%;
        }

        .circle.two {
            width: 130px;
            height: 130px;
            bottom: 12%;
            right: 15%;
            animation-delay: 2s;
        }

        @keyframes float {
            0%, 100% { transform: translateY(0); }
            50% { transform: translateY(-30px); }
        }

        .container {
            position: relative;
            text-align: center;
            padding: 65px 85px;
            max-width: 90%;

            background: rgba(255,255,255,0.12);
            border: 1px solid rgba(255,255,255,0.3);
            border-radius: 25px;

            backdrop-filter: blur(15px);

            box-shadow: 0 15px 40px rgba(0,0,0,0.3);

            animation: appear 1.5s ease;
        }

        @keyframes appear {
            from {
                opacity: 0;
                transform: scale(0.8) translateY(30px);
            }
            to {
                opacity: 1;
                transform: scale(1) translateY(0);
            }
        }

        .tag {
            color: #ffce75;
            letter-spacing: 5px;
            font-size: 14px;
            font-weight: bold;
            margin-bottom: 20px;
        }

        h1 {
            font-size: 55px;
            color: white;
            font-weight: 800;
            text-shadow: 0 0 20px rgba(255,255,255,0.4);
        }

        h1 span {
            color: #ffcc70;
        }

        .subtitle {
            color: #eeeeee;
            margin-top: 18px;
            font-size: 17px;
            letter-spacing: 1px;
        }

        .author {
            display: inline-block;
            margin-top: 30px;
            padding: 12px 30px;

            color: white;
            border: 1px solid #ffcc70;
            border-radius: 30px;

            font-size: 16px;
            letter-spacing: 1px;
            transition: 0.4s;
        }

        .author:hover {
            background: #ffcc70;
            color: #222;
            transform: scale(1.08);
        }

        .footer {
            color: rgba(255,255,255,0.7);
            font-size: 12px;
            margin-top: 35px;
        }

        @media(max-width:600px) {
            .container {
                padding: 45px 20px;
            }

            h1 {
                font-size: 34px;
            }

            .subtitle {
                font-size: 14px;
            }
        }

    </style>
</head>

<body>

    <div class="circle one"></div>
    <div class="circle two"></div>

    <div class="container">

        <div class="tag">WELCOME TO THE WORLD OF</div>

        <h1>WELCOME TO <span>DEVOPS</span></h1>

        <p class="subtitle">
            Automate • Integrate • Deploy • Innovate
        </p>

        <div class="author">
            ✨ Created By - Basava Raju V
        </div>

        <div class="footer">
            © 2026 | Powered by Innovation & Technology
        </div>

    </div>

</body>
</html>
