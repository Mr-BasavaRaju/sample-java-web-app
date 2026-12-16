<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>AWS & DevOps | Pipeline</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }

        body {
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            background: #0b0f1a;
            background-image:
                linear-gradient(rgba(0,255,170,0.05) 1px, transparent 1px),
                linear-gradient(90deg, rgba(0,255,170,0.05) 1px, transparent 1px);
            background-size: 40px 40px;
            font-family: "Consolas", "Courier New", monospace;
            color: #cfe8ff;
            padding: 20px;
        }

        .terminal {
            width: 100%;
            max-width: 760px;
            background: #111827;
            border: 1px solid #1f2d46;
            border-radius: 12px;
            box-shadow: 0 0 40px rgba(0,255,170,0.15);
            overflow: hidden;
            animation: rise 1s ease;
        }

        @keyframes rise {
            from { opacity: 0; transform: translateY(40px); }
            to   { opacity: 1; transform: translateY(0); }
        }

        .bar {
            display: flex;
            align-items: center;
            gap: 8px;
            padding: 12px 16px;
            background: #0d1322;
            border-bottom: 1px solid #1f2d46;
        }

        .dot { width: 12px; height: 12px; border-radius: 50%; }
        .red { background: #ff5f56; }
        .yellow { background: #ffbd2e; }
        .green { background: #27c93f; }

        .bar span {
            margin-left: 10px;
            font-size: 13px;
            color: #6b7fa3;
        }

        .body { padding: 35px 40px; }

        .line { margin-bottom: 14px; font-size: 16px; }
        .prompt { color: #00ffaa; }
        .cmd { color: #ffd166; }

        .typing {
            display: inline-block;
            overflow: hidden;
            white-space: nowrap;
            border-right: 2px solid #00ffaa;
            width: 0;
            animation: type 3s steps(28) forwards, blink 0.8s step-end infinite;
        }

        @keyframes type { to { width: 28ch; } }
        @keyframes blink { 50% { border-color: transparent; } }

        h1 {
            margin: 25px 0 10px;
            font-size: 42px;
            color: #fff;
            letter-spacing: 2px;
        }

        h1 span {
            color: #00ffaa;
            text-shadow: 0 0 15px rgba(0,255,170,0.7);
        }

        .pipeline {
            display: flex;
            flex-wrap: wrap;
            gap: 10px;
            margin: 25px 0;
        }

        .stage {
            padding: 8px 16px;
            border: 1px solid #00ffaa;
            border-radius: 6px;
            font-size: 14px;
            color: #00ffaa;
            opacity: 0;
            animation: pop 0.6s ease forwards;
        }

        .stage:nth-child(1) { animation-delay: 3.2s; }
        .stage:nth-child(2) { animation-delay: 3.6s; }
        .stage:nth-child(3) { animation-delay: 4.0s; }
        .stage:nth-child(4) { animation-delay: 4.4s; }

        @keyframes pop {
            from { opacity: 0; transform: scale(0.7); }
            to   { opacity: 1; transform: scale(1); }
        }

        .author {
            margin-top: 20px;
            padding-top: 18px;
            border-top: 1px dashed #1f2d46;
            font-size: 15px;
            color: #ffd166;
        }

        .footer {
            margin-top: 8px;
            font-size: 12px;
            color: #6b7fa3;
        }

        @media (max-width: 600px) {
            .body { padding: 25px 20px; }
            h1 { font-size: 28px; }
            .line { font-size: 14px; }
        }
    </style>
</head>

<body>
    <div class="terminal">
        <div class="bar">
            <div class="dot red"></div>
            <div class="dot yellow"></div>
            <div class="dot green"></div>
            <span>basava@devops:~/pipeline</span>
        </div>

        <div class="body">
            <div class="line">
                <span class="prompt">$</span>
                <span class="cmd typing">./deploy --env=production</span>
            </div>

            <h1>HELLO, <span>DEVOPS</span></h1>

            <div class="line">Build &rarr; Test &rarr; Release &rarr; Monitor</div>

            <div class="pipeline">
                <div class="stage">✔ Build</div>
                <div class="stage">✔ Test</div>
                <div class="stage">✔ Deploy</div>
                <div class="stage">✔ Monitor</div>
            </div>

            <div class="author">&gt; Created by Basava Raju V</div>
            <div class="footer">&copy; 2026 | Powered by Innovation &amp; Technology</div>
        </div>
    </div>
</body>
</html>
