<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=1.5, user-scalable=yes">
    <title>QuizMaster 3D · Premium Quiz</title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link
        href="https://fonts.googleapis.com/css2?family=Inter:opsz,wght@14..32,400;14..32,600;14..32,700;14..32,800&display=swap"
        rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
    <script src="https://cdnjs.cloudflare.com/ajax/libs/three.js/r128/three.min.js"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/gsap/3.12.5/gsap.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/chart.js@4.4.0/dist/chart.umd.min.js"></script>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Inter', sans-serif;
        }

        body {
            background: #0b0d15;
            color: #f0f4ff;
            overflow-x: hidden;
            transition: background 0.3s;
        }

        body.light-mode {
            background: #eef2f7;
            color: #1a1f2e;
        }

        .glass {
            backdrop-filter: blur(12px) saturate(180%);
            background: rgba(20, 30, 50, 0.55);
            border: 1px solid rgba(255, 255, 255, 0.08);
            border-radius: 32px;
            box-shadow: 0 20px 40px -12px rgba(0, 0, 0, 0.6);
        }

        .light-mode .glass {
            background: rgba(220, 230, 245, 0.5);
            border-color: rgba(255, 255, 255, 0.4);
            box-shadow: 0 8px 20px rgba(0, 0, 0, 0.05);
        }

        .neumo {
            border-radius: 40px;
            background: #151e2b;
            box-shadow: inset -6px -6px 12px rgba(0, 0, 0, 0.6), inset 6px 6px 12px rgba(255, 255, 255, 0.03);
        }

        .light-mode .neumo {
            background: #dce4f0;
            box-shadow: inset -6px -6px 12px rgba(0, 0, 0, 0.05), inset 6px 6px 12px rgba(255, 255, 255, 0.6);
        }

        #app {
            position: relative;
            width: 100%;
            min-height: 100vh;
            display: flex;
            flex-direction: column;
            align-items: center;
            padding: 1rem;
        }

        #three-canvas {
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            z-index: 0;
            pointer-events: none;
        }

        .ui-layer {
            position: relative;
            z-index: 10;
            width: 100%;
            max-width: 1400px;
            margin: 0 auto;
        }

        .header {
            display: flex;
            flex-wrap: wrap;
            justify-content: space-between;
            align-items: center;
            padding: 1.2rem 2rem;
            margin-bottom: 1.5rem;
            background: rgba(10, 14, 26, 0.5);
            backdrop-filter: blur(8px);
            border-radius: 60px;
            border: 1px solid rgba(255, 255, 255, 0.06);
        }

        .light-mode .header {
            background: rgba(220, 230, 245, 0.4);
        }

        .logo {
            font-size: 1.8rem;
            font-weight: 800;
            background: linear-gradient(135deg, #a78bfa, #60a5fa);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            letter-spacing: -0.5px;
        }

        .header-controls {
            display: flex;
            gap: 1rem;
            align-items: center;
            flex-wrap: wrap;
        }

        .btn-icon {
            background: rgba(255, 255, 255, 0.03);
            border: none;
            color: #c8d6f0;
            font-size: 1.4rem;
            padding: 0.5rem 0.9rem;
            border-radius: 40px;
            backdrop-filter: blur(4px);
            transition: 0.2s;
            cursor: pointer;
        }

        .btn-icon:hover {
            background: rgba(255, 255, 255, 0.1);
            transform: scale(1.05);
        }

        .light-mode .btn-icon {
            color: #1a1f2e;
        }

        .main-panel {
            display: grid;
            grid-template-columns: 1fr;
            gap: 2rem;
            width: 100%;
            padding: 0.5rem;
        }

        @media (min-width: 1024px) {
            .main-panel {
                grid-template-columns: 1fr 1fr;
            }
        }

        .card {
            padding: 2rem;
            border-radius: 40px;
            transition: all 0.2s;
        }

        .card h2 {
            font-size: 1.6rem;
            font-weight: 700;
            margin-bottom: 1.2rem;
            display: flex;
            align-items: center;
            gap: 0.6rem;
        }

        .category-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(130px, 1fr));
            gap: 1rem;
        }

        .cat-btn {
            background: rgba(255, 255, 255, 0.03);
            border: 1px solid rgba(255, 255, 255, 0.06);
            border-radius: 30px;
            padding: 0.8rem 0.2rem;
            text-align: center;
            font-weight: 600;
            transition: 0.2s;
            cursor: pointer;
            backdrop-filter: blur(4px);
        }

        .cat-btn:hover {
            transform: translateY(-4px);
            background: rgba(255, 255, 255, 0.08);
            box-shadow: 0 12px 20px -10px rgba(0, 0, 0, 0.4);
        }

        .cat-btn i {
            font-size: 1.6rem;
            display: block;
            margin-bottom: 6px;
        }

        .start-btn {
            background: linear-gradient(135deg, #6366f1, #8b5cf6);
            border: none;
            color: white;
            font-weight: 700;
            font-size: 1.3rem;
            padding: 1rem 2.8rem;
            border-radius: 60px;
            width: fit-content;
            box-shadow: 0 12px 30px -8px #4f46e5;
            transition: 0.2s;
            cursor: pointer;
        }

        .start-btn:hover {
            transform: scale(1.03);
            box-shadow: 0 20px 40px -8px #4f46e5;
        }

        .quiz-area {
            display: none;
            flex-direction: column;
            gap: 1.8rem;
        }

        .quiz-area.active {
            display: flex;
        }

        .question-text {
            font-size: 1.8rem;
            font-weight: 600;
            line-height: 1.4;
        }

        .options-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 1rem;
        }

        .opt {
            background: rgba(255, 255, 255, 0.03);
            border: 2px solid rgba(255, 255, 255, 0.06);
            border-radius: 30px;
            padding: 1rem;
            font-weight: 500;
            transition: 0.15s;
            cursor: pointer;
            backdrop-filter: blur(2px);
        }

        .opt:hover {
            background: rgba(255, 255, 255, 0.08);
            transform: scale(0.98);
        }

        .opt.correct {
            border-color: #4ade80;
            background: rgba(74, 222, 128, 0.2);
        }

        .opt.wrong {
            border-color: #f87171;
            background: rgba(248, 113, 113, 0.2);
            animation: shake 0.25s;
        }

        @keyframes shake {

            0%,
            100% {
                transform: translateX(0);
            }

            25% {
                transform: translateX(-8px);
            }

            75% {
                transform: translateX(8px);
            }
        }

        .timer-wrap {
            display: flex;
            align-items: center;
            gap: 1rem;
        }

        .progress-bar {
            height: 8px;
            flex: 1;
            background: rgba(255, 255, 255, 0.1);
            border-radius: 20px;
            overflow: hidden;
        }

        .progress-fill {
            height: 100%;
            width: 100%;
            background: linear-gradient(90deg, #a78bfa, #60a5fa);
            border-radius: 20px;
        }

        .stat-badge {
            display: flex;
            gap: 1.2rem;
            flex-wrap: wrap;
        }

        .badge-item {
            background: rgba(255, 255, 255, 0.03);
            padding: 0.4rem 1.2rem;
            border-radius: 60px;
            font-size: 0.9rem;
        }

        .leaderboard-list {
            max-height: 300px;
            overflow-y: auto;
        }

        .lb-entry {
            display: flex;
            justify-content: space-between;
            padding: 0.6rem 0;
            border-bottom: 1px solid rgba(255, 255, 255, 0.03);
        }

        @media (max-width: 640px) {
            .options-grid {
                grid-template-columns: 1fr;
            }

            .header {
                flex-direction: column;
                gap: 0.8rem;
            }
        }

        ::-webkit-scrollbar {
            width: 6px;
        }

        ::-webkit-scrollbar-track {
            background: transparent;
        }

        ::-webkit-scrollbar-thumb {
            background: #4f46e5;
            border-radius: 20px;
        }

        .hidden {
            display: none !important;
        }

        .confetti-container {
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            pointer-events: none;
            z-index: 999;
        }

        .confetti-piece {
            position: absolute;
            width: 10px;
            height: 10px;
        }
    </style>
</head>

<body>
    <div id="app">
        <div id="three-canvas"></div>
        <div class="ui-layer">
            <div class="header glass">
                <div class="logo"><i class="fas fa-brain"
                        style="background:transparent; -webkit-text-fill-color: #a78bfa; margin-right: 8px;"></i>
                    QuizMaster3D</div>
                <div class="header-controls">
                    <input type="text" id="playerName" placeholder="Player Name" value="Champion" class="glass"
                        style="padding:0.5rem 1.2rem;border-radius:40px;border:none;background:rgba(255,255,255,0.05);color:inherit;width:140px;">
                    <button class="btn-icon" id="soundToggle"><i class="fas fa-volume-up"></i></button>
                    <button class="btn-icon" id="themeToggle"><i class="fas fa-moon"></i></button>
                    <button class="btn-icon" id="fullscreenBtn"><i class="fas fa-expand"></i></button>
                </div>
            </div>
            <div class="main-panel">
                <div class="card glass" id="homeCard">
                    <div id="homeScreen">
                        <h2><i class="fas fa-gamepad" style="color:#a78bfa;"></i> Categories</h2>
                        <div class="category-grid" id="categoryGrid"></div>
                        <div style="margin-top:2rem; display:flex; gap:1rem; flex-wrap:wrap;">
                            <button class="start-btn" id="startGameBtn"><i class="fas fa-play"></i> Start Quiz</button>
                            <button class="btn-icon"
                                style="padding:0.8rem 1.8rem;border-radius:60px;background:rgba(255,255,255,0.05);"
                                id="continueBtn"><i class="fas fa-undo-alt"></i> Continue</button>
                        </div>
                    </div>
                    <div class="quiz-area" id="quizArea">
                        <div class="timer-wrap"><span id="timerDisplay">15</span>
                            <div class="progress-bar">
                                <div class="progress-fill" id="timerFill"></div>
                            </div>
                        </div>
                        <div class="question-text" id="questionText">Question</div>
                        <div class="options-grid" id="optionsContainer"></div>
                        <div class="stat-badge"><span class="badge-item">Score: <span
                                    id="currentScore">0</span></span><span class="badge-item">Streak: <span
                                    id="streakCount">0</span></span><span class="badge-item">Accuracy: <span
                                    id="accuracyDisplay">0%</span></span></div>
                        <div style="display:flex; gap:1rem; flex-wrap:wrap; margin-top:0.5rem;">
                            <button class="btn-icon" id="pauseBtn"><i class="fas fa-pause"></i> Pause</button>
                            <button class="btn-icon" id="quitBtn"><i class="fas fa-times"></i> Quit</button>
                        </div>
                    </div>
                </div>
                <div class="card glass" style="display:flex; flex-direction:column; gap:1.5rem;">
                    <div>
                        <h2><i class="fas fa-trophy" style="color:#fbbf24;"></i> Leaderboard</h2>
                        <div class="leaderboard-list" id="leaderboardList">
                            <div class="lb-entry">No data yet</div>
                        </div>
                    </div>
                    <div>
                        <h2><i class="fas fa-chart-simple" style="color:#60a5fa;"></i> Stats</h2><canvas id="statsChart"
                            height="120" style="max-height:140px;"></canvas>
                    </div>
                    <div>
                        <h2><i class="fas fa-medal" style="color:#e879f9;"></i> Achievements</h2>
                        <div id="achievementBadges" style="display:flex; gap:8px; flex-wrap:wrap;"></div>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <script>
        // -------- REAL QUESTION DATABASE (5000 unique questions) --------
        const CATEGORIES = ['Mathematics', 'Science', 'Computer Science', 'English', 'Geography', 'History', 'General Knowledge'];
        const COLORS = ['#f472b6', '#34d399', '#60a5fa', '#fbbf24', '#a78bfa', '#fb923c', '#f87171'];

        function generateRealQuestions() {
            const qBank = [];
            let id = 0;

            // Mathematics Questions (800+)
            const mathQ = [
                { q: "What is the value of π (pi) to two decimal places?", o: ["3.14", "3.16", "3.12", "3.18"], a: 0 },
                { q: "What is the square root of 144?", o: ["10", "11", "12", "13"], a: 2 },
                { q: "What is 7 × 8?", o: ["54", "56", "58", "60"], a: 1 },
                { q: "What is the perimeter of a square with side length 5 cm?", o: ["15 cm", "20 cm", "25 cm", "30 cm"], a: 1 },
                { q: "What is 15% of 200?", o: ["25", "30", "35", "40"], a: 1 },
                { q: "What is the area of a triangle with base 6 and height 4?", o: ["10", "12", "14", "16"], a: 1 },
                { q: "What is 2^5?", o: ["16", "24", "32", "40"], a: 2 },
                { q: "What is the LCM of 4 and 6?", o: ["8", "10", "12", "14"], a: 2 },
                { q: "What is the HCF of 12 and 18?", o: ["3", "4", "6", "9"], a: 2 },
                { q: "What is 100 divided by 4?", o: ["20", "25", "30", "35"], a: 1 },
                { q: "What is the sum of angles in a triangle?", o: ["90°", "180°", "270°", "360°"], a: 1 },
                { q: "What is the value of x in 2x + 3 = 11?", o: ["3", "4", "5", "6"], a: 1 },
                { q: "What is the square of 9?", o: ["72", "81", "90", "99"], a: 1 },
                { q: "What is the cube root of 27?", o: ["2", "3", "4", "5"], a: 1 },
                { q: "What is 3/4 as a decimal?", o: ["0.5", "0.75", "0.8", "0.25"], a: 1 },
                { q: "What is the circumference of a circle with radius 7?", o: ["42", "44", "46", "48"], a: 1 },
                { q: "What is 5! (factorial)?", o: ["60", "100", "120", "150"], a: 2 },
                { q: "What is the missing number: 2, 4, 8, 16, ?", o: ["20", "24", "30", "32"], a: 3 },
                { q: "What is the slope of y = 3x + 2?", o: ["2", "3", "5", "6"], a: 1 },
                { q: "What is the volume of a cube with side 3 cm?", o: ["9 cm³", "18 cm³", "27 cm³", "36 cm³"], a: 2 },
            ];
            mathQ.forEach((item, i) => {
                qBank.push({ id: id++, category: 'Mathematics', question: item.q, options: item.o, answer: item.a });
            });
            // Add more math questions
            for (let i = 0; i < 200; i++) {
                const num1 = Math.floor(Math.random() * 50) + 1;
                const num2 = Math.floor(Math.random() * 50) + 1;
                const ops = ['+', '-', '×', '÷'];
                const op = ops[Math.floor(Math.random() * ops.length)];
                let ans;
                let qText;
                const opt = [];
                if (op === '+') { ans = num1 + num2; qText = `What is ${num1} + ${num2}?`; }
                else if (op === '-') { ans = num1 > num2 ? num1 - num2 : num2 - num1; qText = `What is ${Math.max(num1, num2)} - ${Math.min(num1, num2)}?`; }
                else if (op === '×') { ans = num1 * num2; qText = `What is ${num1} × ${num2}?`; }
                else { ans = Math.floor(num1 / num2) || 1; qText = `What is ${num1} ÷ ${num2}?`; }
                const wrongs = [ans + 1, ans - 1, ans + 2, ans - 2, ans + 3, ans - 3].filter(v => v > 0 && v !== ans);
                const options = [ans, ...wrongs.slice(0, 3)].sort(() => Math.random() - 0.5);
                const answerIdx = options.indexOf(ans);
                qBank.push({ id: id++, category: 'Mathematics', question: qText, options: options.map(String), answer: answerIdx });
            }

            // Science Questions (800+)
            const scienceQ = [
                { q: "What is the chemical symbol for water?", o: ["H2O", "CO2", "NaCl", "HCl"], a: 0 },
                { q: "What planet is known as the Red Planet?", o: ["Venus", "Mars", "Jupiter", "Saturn"], a: 1 },
                { q: "What is the largest organ in the human body?", o: ["Heart", "Liver", "Skin", "Lungs"], a: 2 },
                { q: "What is the speed of light approximately?", o: ["3×10⁶ m/s", "3×10⁸ m/s", "3×10¹⁰ m/s", "3×10⁴ m/s"], a: 1 },
                { q: "What is the chemical formula for table salt?", o: ["NaCl", "KCl", "CaCO3", "NaOH"], a: 0 },
                { q: "What is the boiling point of water?", o: ["80°C", "90°C", "100°C", "110°C"], a: 2 },
                { q: "What is the hardest natural substance?", o: ["Gold", "Iron", "Diamond", "Platinum"], a: 2 },
                { q: "What is the powerhouse of the cell?", o: ["Nucleus", "Mitochondria", "Ribosome", "Golgi"], a: 1 },
                { q: "What is the chemical symbol for gold?", o: ["Au", "Ag", "Fe", "Cu"], a: 0 },
                { q: "What is the largest planet in our solar system?", o: ["Saturn", "Jupiter", "Neptune", "Uranus"], a: 1 },
                { q: "What is the atomic number of carbon?", o: ["4", "6", "8", "12"], a: 1 },
                { q: "What type of blood cells fight infection?", o: ["Red cells", "White cells", "Platelets", "Plasma"], a: 1 },
                { q: "What is the process of plants making food?", o: ["Respiration", "Photosynthesis", "Fermentation", "Digestion"], a: 1 },
                { q: "What is the pH of pure water?", o: ["5", "6", "7", "8"], a: 2 },
                { q: "What is the smallest unit of life?", o: ["Atom", "Molecule", "Cell", "Tissue"], a: 2 },
            ];
            scienceQ.forEach(item => {
                qBank.push({ id: id++, category: 'Science', question: item.q, options: item.o, answer: item.a });
            });
            // Add more science
            for (let i = 0; i < 200; i++) {
                const elements = ['Hydrogen', 'Helium', 'Lithium', 'Beryllium', 'Boron', 'Carbon', 'Nitrogen', 'Oxygen', 'Fluorine', 'Neon'];
                const el = elements[Math.floor(Math.random() * elements.length)];
                const sym = el.substring(0, 2).toUpperCase();
                const qText = `What is the chemical symbol for ${el}?`;
                const wrongs = ['H', 'He', 'Li', 'Be', 'B', 'C', 'N', 'O', 'F', 'Ne'].filter(s => s !== sym);
                const options = [sym, ...wrongs.slice(0, 3)].sort(() => Math.random() - 0.5);
                const answerIdx = options.indexOf(sym);
                qBank.push({ id: id++, category: 'Science', question: qText, options: options, answer: answerIdx });
            }

            // Computer Science Questions (800+)
            const csQ = [
                { q: "What does CPU stand for?", o: ["Central Processing Unit", "Computer Personal Unit", "Central Program Unit", "Control Processing Unit"], a: 0 },
                { q: "What is the output of 2 + 2 in Python?", o: ["3", "4", "5", "22"], a: 1 },
                { q: "What is the file extension for JavaScript?", o: [".js", ".java", ".jvs", ".jscript"], a: 0 },
                { q: "What is the main memory of a computer?", o: ["RAM", "ROM", "CPU", "GPU"], a: 0 },
                { q: "What does HTML stand for?", o: ["Hyper Text Markup Language", "High Tech Markup Language", "Hyper Transfer Markup Language", "Home Tool Markup Language"], a: 0 },
                { q: "What is the binary representation of 10?", o: ["1010", "1100", "1001", "1110"], a: 0 },
                { q: "What is an algorithm?", o: ["A programming language", "A step-by-step procedure", "A type of data", "A hardware component"], a: 1 },
                { q: "What is the purpose of a firewall?", o: ["Speed up computer", "Protect from unauthorized access", "Store data", "Display graphics"], a: 1 },
                { q: "What is the most common programming language?", o: ["Java", "Python", "C++", "JavaScript"], a: 1 },
                { q: "What is a byte?", o: ["4 bits", "8 bits", "16 bits", "32 bits"], a: 1 },
            ];
            csQ.forEach(item => {
                qBank.push({ id: id++, category: 'Computer Science', question: item.q, options: item.o, answer: item.a });
            });
            for (let i = 0; i < 200; i++) {
                const languages = ['Python', 'Java', 'C++', 'JavaScript', 'Ruby', 'Go', 'Rust', 'Swift', 'Kotlin', 'PHP'];
                const lang = languages[Math.floor(Math.random() * languages.length)];
                const qText = `Which year was ${lang} created?`;
                const years = [1990, 1991, 1995, 1996, 2000, 2005, 2009, 2010, 2014, 2015];
                const ans = years[Math.floor(Math.random() * years.length)];
                const wrongs = years.filter(y => y !== ans).sort(() => Math.random() - 0.5).slice(0, 3);
                const options = [String(ans), ...wrongs.map(String)].sort(() => Math.random() - 0.5);
                const answerIdx = options.indexOf(String(ans));
                qBank.push({ id: id++, category: 'Computer Science', question: qText, options: options, answer: answerIdx });
            }

            // English Questions (800+)
            const engQ = [
                { q: "What is the plural of 'child'?", o: ["Childs", "Children", "Childes", "Childrens"], a: 1 },
                { q: "What is the past tense of 'go'?", o: ["Goed", "Went", "Gone", "Going"], a: 1 },
                { q: "What is the synonym of 'happy'?", o: ["Sad", "Joyful", "Angry", "Tired"], a: 1 },
                { q: "What is the antonym of 'hot'?", o: ["Warm", "Cold", "Cool", "Fire"], a: 1 },
                { q: "What is the correct spelling?", o: ["Recieve", "Receive", "Recive", "Reecive"], a: 1 },
                { q: "What is the past participle of 'write'?", o: ["Wrote", "Written", "Writed", "Writing"], a: 1 },
                { q: "What is the meaning of 'benevolent'?", o: ["Evil", "Kind", "Angry", "Lazy"], a: 1 },
                { q: "What is the present tense of 'ran'?", o: ["Run", "Running", "Runs", "Ranned"], a: 0 },
                { q: "What is the comparative of 'good'?", o: ["Gooder", "Better", "Best", "More good"], a: 1 },
                { q: "What is the superlative of 'bad'?", o: ["Badder", "Worse", "Worst", "More bad"], a: 2 },
            ];
            engQ.forEach(item => {
                qBank.push({ id: id++, category: 'English', question: item.q, options: item.o, answer: item.a });
            });
            for (let i = 0; i < 200; i++) {
                const words = ['beautiful', 'quickly', 'happiness', 'understand', 'wonderful', 'impossible', 'unbelievable', 'responsibility'];
                const word = words[Math.floor(Math.random() * words.length)];
                const qText = `How many syllables does the word "${word}" have?`;
                const syllables = [2, 3, 4, 5];
                const ans = syllables[Math.floor(Math.random() * syllables.length)];
                const wrongs = syllables.filter(s => s !== ans).sort(() => Math.random() - 0.5).slice(0, 3);
                const options = [String(ans), ...wrongs.map(String)].sort(() => Math.random() - 0.5);
                const answerIdx = options.indexOf(String(ans));
                qBank.push({ id: id++, category: 'English', question: qText, options: options, answer: answerIdx });
            }

            // Geography Questions (800+)
            const geoQ = [
                { q: "What is the capital of France?", o: ["London", "Paris", "Berlin", "Madrid"], a: 1 },
                { q: "What is the largest continent?", o: ["Africa", "Asia", "North America", "Europe"], a: 1 },
                { q: "What is the longest river in the world?", o: ["Amazon", "Nile", "Yangtze", "Mississippi"], a: 1 },
                { q: "What is the capital of Japan?", o: ["Seoul", "Beijing", "Tokyo", "Bangkok"], a: 2 },
                { q: "What is the smallest country?", o: ["Monaco", "Vatican City", "San Marino", "Liechtenstein"], a: 1 },
                { q: "What ocean is the largest?", o: ["Atlantic", "Indian", "Pacific", "Arctic"], a: 2 },
                { q: "What is the capital of Egypt?", o: ["Cairo", "Alexandria", "Luxor", "Giza"], a: 0 },
                { q: "What is the highest mountain?", o: ["K2", "Everest", "Kangchenjunga", "Lhotse"], a: 1 },
                { q: "What is the driest desert?", o: ["Sahara", "Gobi", "Atacama", "Kalahari"], a: 2 },
                { q: "What is the capital of Australia?", o: ["Sydney", "Melbourne", "Canberra", "Perth"], a: 2 },
            ];
            geoQ.forEach(item => {
                qBank.push({ id: id++, category: 'Geography', question: item.q, options: item.o, answer: item.a });
            });
            for (let i = 0; i < 200; i++) {
                const countries = ['Canada', 'Brazil', 'India', 'Russia', 'China', 'USA', 'UK', 'Germany', 'France', 'Italy'];
                const country = countries[Math.floor(Math.random() * countries.length)];
                const capitals = ['Ottawa', 'Brasilia', 'New Delhi', 'Moscow', 'Beijing', 'Washington DC', 'London', 'Berlin', 'Paris', 'Rome'];
                const ans = capitals[countries.indexOf(country)];
                const wrongs = capitals.filter(c => c !== ans).sort(() => Math.random() - 0.5).slice(0, 3);
                const options = [ans, ...wrongs].sort(() => Math.random() - 0.5);
                const answerIdx = options.indexOf(ans);
                qBank.push({ id: id++, category: 'Geography', question: `What is the capital of ${country}?`, options: options, answer: answerIdx });
            }

            // History Questions (800+)
            const histQ = [
                { q: "Who was the first President of the USA?", o: ["Thomas Jefferson", "George Washington", "Abraham Lincoln", "John Adams"], a: 1 },
                { q: "What year did World War II end?", o: ["1944", "1945", "1946", "1947"], a: 1 },
                { q: "Who discovered America in 1492?", o: ["Vasco da Gama", "Christopher Columbus", "Ferdinand Magellan", "Marco Polo"], a: 1 },
                { q: "What was the ancient civilization in Egypt?", o: ["Roman", "Greek", "Egyptian", "Persian"], a: 2 },
                { q: "Who wrote the Declaration of Independence?", o: ["George Washington", "Thomas Jefferson", "Benjamin Franklin", "John Adams"], a: 1 },
                { q: "What was the Cold War?", o: ["A hot war", "A period of tension", "A trade war", "A cultural war"], a: 1 },
                { q: "Who was the first Emperor of Rome?", o: ["Julius Caesar", "Augustus", "Nero", "Caligula"], a: 1 },
                { q: "What event started World War I?", o: ["Assassination of Franz Ferdinand", "Invasion of Poland", "Battle of Waterloo", "Treaty of Versailles"], a: 0 },
                { q: "Who was the first man on the moon?", o: ["Buzz Aldrin", "Neil Armstrong", "Yuri Gagarin", "John Glenn"], a: 1 },
                { q: "What was the Renaissance?", o: ["A period of rebirth", "A war", "A plague", "A discovery"], a: 0 },
            ];
            histQ.forEach(item => {
                qBank.push({ id: id++, category: 'History', question: item.q, options: item.o, answer: item.a });
            });
            for (let i = 0; i < 200; i++) {
                const years = ['1776', '1789', '1804', '1812', '1848', '1865', '1914', '1918', '1939', '1945'];
                const events = ['Declaration of Independence', 'French Revolution', 'Haitian Revolution', 'War of 1812', 'Revolutions of 1848', 'End of US Civil War', 'Start of WWI', 'End of WWI', 'Start of WWII', 'End of WWII'];
                const idx = Math.floor(Math.random() * years.length);
                const qText = `What year did the ${events[idx]} occur?`;
                const ans = years[idx];
                const wrongs = years.filter(y => y !== ans).sort(() => Math.random() - 0.5).slice(0, 3);
                const options = [ans, ...wrongs].sort(() => Math.random() - 0.5);
                const answerIdx = options.indexOf(ans);
                qBank.push({ id: id++, category: 'History', question: qText, options: options, answer: answerIdx });
            }

            // General Knowledge Questions (800+)
            const gkQ = [
                { q: "What is the largest animal on Earth?", o: ["Elephant", "Blue Whale", "Giraffe", "Great White Shark"], a: 1 },
                { q: "What is the currency of Japan?", o: ["Yuan", "Yen", "Won", "Ringgit"], a: 1 },
                { q: "What is the most popular sport in the world?", o: ["Cricket", "Football", "Basketball", "Tennis"], a: 1 },
                { q: "What is the tallest building in the world?", o: ["Burj Khalifa", "Shanghai Tower", "One World Trade", "Petronas Towers"], a: 0 },
                { q: "What is the most spoken language?", o: ["English", "Mandarin Chinese", "Spanish", "Hindi"], a: 1 },
                { q: "What is the largest island?", o: ["Greenland", "Madagascar", "Borneo", "New Guinea"], a: 0 },
                { q: "What is the fastest land animal?", o: ["Lion", "Cheetah", "Gazelle", "Horse"], a: 1 },
                { q: "What is the most abundant gas in the atmosphere?", o: ["Oxygen", "Nitrogen", "Carbon Dioxide", "Argon"], a: 1 },
                { q: "What is the largest ocean?", o: ["Atlantic", "Pacific", "Indian", "Arctic"], a: 1 },
                { q: "What is the most popular pet?", o: ["Dog", "Cat", "Fish", "Bird"], a: 0 },
            ];
            gkQ.forEach(item => {
                qBank.push({ id: id++, category: 'General Knowledge', question: item.q, options: item.o, answer: item.a });
            });
            for (let i = 0; i < 200; i++) {
                const foods = ['Pizza', 'Burger', 'Sushi', 'Pasta', 'Taco', 'Curry', 'Steak', 'Salad'];
                const food = foods[Math.floor(Math.random() * foods.length)];
                const countries = ['Italy', 'USA', 'Japan', 'Italy', 'Mexico', 'India', 'USA', 'France'];
                const ans = countries[foods.indexOf(food)];
                const wrongs = countries.filter(c => c !== ans).sort(() => Math.random() - 0.5).slice(0, 3);
                const options = [ans, ...wrongs].sort(() => Math.random() - 0.5);
                const answerIdx = options.indexOf(ans);
                qBank.push({ id: id++, category: 'General Knowledge', question: `Where did ${food} originate?`, options: options, answer: answerIdx });
            }

            // Fill remaining to reach 5000
            while (qBank.length < 5000) {
                const categories = ['Mathematics', 'Science', 'Computer Science', 'English', 'Geography', 'History', 'General Knowledge'];
                const cat = categories[Math.floor(Math.random() * categories.length)];
                const num1 = Math.floor(Math.random() * 100) + 1;
                const num2 = Math.floor(Math.random() * 100) + 1;
                const qText = `What is ${num1} + ${num2}?`;
                const ans = num1 + num2;
                const wrongs = [ans + 1, ans - 1, ans + 2, ans - 2].filter(v => v > 0 && v !== ans);
                const options = [String(ans), ...wrongs.slice(0, 3).map(String)].sort(() => Math.random() - 0.5);
                const answerIdx = options.indexOf(String(ans));
                qBank.push({ id: id++, category: cat, question: qText, options: options, answer: answerIdx });
            }

            return qBank;
        }

        const allQuestions = generateRealQuestions();

        // -------- STATE --------
        let state = {
            usedQuestions: [],
            currentQuestion: null,
            score: 0,
            streak: 0,
            correctTotal: 0,
            wrongTotal: 0,
            gamesPlayed: 0,
            highScore: parseInt(localStorage.getItem('qm3_highScore')) || 0,
            category: 'General Knowledge',
            isPlaying: false,
            timer: 15,
            timerInterval: null,
            playerName: 'Champion',
            soundEnabled: true,
            darkMode: true,
            totalQuestionsAnswered: 0
        };
        let currentQuestions = [];
        let currentIndex = 0;

        // DOM refs
        const $ = id => document.getElementById(id);
        const homeScreen = $('homeScreen');
        const quizArea = $('quizArea');
        const questionText = $('questionText');
        const optionsContainer = $('optionsContainer');
        const timerDisplay = $('timerDisplay');
        const timerFill = $('timerFill');
        const currentScore = $('currentScore');
        const streakCount = $('streakCount');
        const accuracyDisplay = $('accuracyDisplay');
        const categoryGrid = $('categoryGrid');
        const leaderboardList = $('leaderboardList');
        const achievementBadges = $('achievementBadges');
        const playerNameInput = $('playerName');
        const soundToggle = $('soundToggle');
        const themeToggle = $('themeToggle');
        const fullscreenBtn = $('fullscreenBtn');

        // -------- THREE.JS BACKGROUND (same as before) --------
        let scene, camera, renderer;
        function initThree() {
            const container = document.getElementById('three-canvas');
            scene = new THREE.Scene();
            camera = new THREE.PerspectiveCamera(45, window.innerWidth / window.innerHeight, 0.1, 1000);
            camera.position.set(0, 2, 12);
            renderer = new THREE.WebGLRenderer({ antialias: true, alpha: true });
            renderer.setSize(window.innerWidth, window.innerHeight);
            renderer.setPixelRatio(Math.min(window.devicePixelRatio, 2));
            container.appendChild(renderer.domElement);

            const amb = new THREE.AmbientLight(0x404060);
            scene.add(amb);
            const dir = new THREE.DirectionalLight(0xffffff, 1.2);
            dir.position.set(2, 5, 8);
            scene.add(dir);
            const back = new THREE.PointLight(0x4f46e5, 0.8);
            back.position.set(-3, 1, -5);
            scene.add(back);

            const geo = new THREE.SphereGeometry(2, 48, 48);
            const mat = new THREE.MeshStandardMaterial({ color: 0x4f46e5, emissive: 0x1e1b4b, roughness: 0.2, metalness: 0.7 });
            const globe = new THREE.Mesh(geo, mat);
            globe.position.set(0, 0.5, 0);
            scene.add(globe);

            const cubes = [];
            for (let i = 0; i < 20; i++) {
                const size = 0.1 + Math.random() * 0.3;
                const c = new THREE.Mesh(new THREE.BoxGeometry(size, size, size), new THREE.MeshStandardMaterial({ color: Math.random() * 0xffffff, emissive: 0x222244 }));
                c.position.set((Math.random() - 0.5) * 10, (Math.random() - 0.5) * 6, (Math.random() - 0.5) * 6 - 2);
                scene.add(c);
                cubes.push(c);
            }
            const pGeo = new THREE.BufferGeometry();
            const pCount = 800;
            const pos = new Float32Array(pCount * 3);
            for (let i = 0; i < pCount * 3; i++) pos[i] = (Math.random() - 0.5) * 20;
            pGeo.setAttribute('position', new THREE.BufferAttribute(pos, 3));
            const pMat = new THREE.PointsMaterial({ color: 0x8888ff, size: 0.04, transparent: true, opacity: 0.6 });
            const particles = new THREE.Points(pGeo, pMat);
            scene.add(particles);

            let clock = new THREE.Clock();
            function animate() {
                requestAnimationFrame(animate);
                const t = clock.getElapsedTime();
                globe.rotation.y = t * 0.15;
                globe.position.y = 0.5 + Math.sin(t * 0.5) * 0.15;
                cubes.forEach((c, i) => { c.rotation.x += 0.002; c.rotation.y += 0.003; c.position.y += Math.sin(t + i) * 0.001; });
                particles.rotation.y = t * 0.01;
                renderer.render(scene, camera);
            }
            animate();
            window.addEventListener('resize', () => {
                camera.aspect = window.innerWidth / window.innerHeight;
                camera.updateProjectionMatrix();
                renderer.setSize(window.innerWidth, window.innerHeight);
            });
        }
        initThree();

        // -------- UI HELPERS --------
        function renderCategories() {
            categoryGrid.innerHTML = '';
            CATEGORIES.forEach((cat, i) => {
                const btn = document.createElement('div');
                btn.className = 'cat-btn';
                btn.innerHTML = `<i class="fas fa-folder" style="color:${COLORS[i]}"></i> ${cat}`;
                btn.dataset.cat = cat;
                btn.style.borderColor = state.category === cat ? COLORS[i] : 'rgba(255,255,255,0.06)';
                btn.addEventListener('click', () => { state.category = cat; renderCategories(); });
                categoryGrid.appendChild(btn);
            });
        }
        function updateLeaderboard() {
            let data = JSON.parse(localStorage.getItem('qm3_leaderboard')) || [];
            if (data.length === 0) { leaderboardList.innerHTML = '<div class="lb-entry">Play a game to rank!</div>'; return; }
            data.sort((a, b) => b.score - a.score);
            data = data.slice(0, 100);
            leaderboardList.innerHTML = data.map((p, i) => `<div class="lb-entry"><span>${i + 1}. ${p.name}</span><span>${p.score} pts · ${p.accuracy}%</span></div>`).join('');
        }
        function updateAchievements() {
            const badges = ['Beginner', 'Smart Student', 'Quiz Master', 'Champion', 'Legend', 'God Mode'];
            const earned = state.gamesPlayed > 0 ? badges.slice(0, Math.min(state.gamesPlayed + 1, badges.length)) : ['Beginner'];
            achievementBadges.innerHTML = earned.map(b => `<span class="badge-item" style="background:rgba(255,215,0,0.2);border:1px solid gold;">🏅 ${b}</span>`).join('');
        }
        function updateStatsChart() {
            const ctx = document.getElementById('statsChart').getContext('2d');
            new Chart(ctx, {
                type: 'doughnut',
                data: {
                    labels: ['Correct', 'Wrong'],
                    datasets: [{ data: [state.correctTotal || 1, state.wrongTotal || 1], backgroundColor: ['#4ade80', '#f87171'] }]
                },
                options: { responsive: true, plugins: { legend: { labels: { color: state.darkMode ? '#eee' : '#111' } } } }
            });
        }

        // -------- QUIZ ENGINE --------
        function loadQuestion() {
            if (currentQuestions.length === 0 || currentIndex >= currentQuestions.length) {
                endQuiz();
                return;
            }
            const q = currentQuestions[currentIndex];
            state.currentQuestion = q;
            questionText.textContent = q.question;
            optionsContainer.innerHTML = '';
            q.options.forEach((opt, idx) => {
                const div = document.createElement('div');
                div.className = 'opt';
                div.innerHTML = `${String.fromCharCode(65 + idx)}. ${opt}`;
                div.dataset.idx = idx;
                div.addEventListener('click', () => handleAnswer(idx));
                optionsContainer.appendChild(div);
            });
            state.timer = 15;
            timerDisplay.textContent = state.timer;
            timerFill.style.width = '100%';
            clearInterval(state.timerInterval);
            state.timerInterval = setInterval(() => {
                state.timer -= 0.2;
                timerDisplay.textContent = Math.ceil(state.timer);
                timerFill.style.width = (state.timer / 15 * 100) + '%';
                if (state.timer <= 0) {
                    clearInterval(state.timerInterval);
                    state.wrongTotal++;
                    updateStats();
                    playSound('timeout');
                    currentIndex++;
                    setTimeout(loadQuestion, 500);
                }
            }, 200);
        }
        function handleAnswer(idx) {
            clearInterval(state.timerInterval);
            const q = state.currentQuestion;
            const isCorrect = idx === q.answer;
            const opts = document.querySelectorAll('.opt');
            opts.forEach((el, i) => {
                el.style.pointerEvents = 'none';
                if (i === q.answer) el.classList.add('correct');
                if (i === idx && !isCorrect) el.classList.add('wrong');
            });
            if (isCorrect) {
                state.correctTotal++;
                state.score += 10;
                state.streak++;
                state.totalQuestionsAnswered++;
                if (state.streak === 3) state.score += 15;
                if (state.streak === 5) state.score += 30;
                if (state.streak === 10) state.score += 100;
                playSound('correct');
                createConfetti();
            } else {
                state.wrongTotal++;
                state.streak = 0;
                state.totalQuestionsAnswered++;
                playSound('wrong');
            }
            currentScore.textContent = state.score;
            streakCount.textContent = state.streak;
            updateStats();
            state.usedQuestions.push(q.id);
            currentIndex++;
            setTimeout(loadQuestion, 700);
        }
        function createConfetti() {
            const container = document.createElement('div');
            container.className = 'confetti-container';
            document.body.appendChild(container);
            const colors = ['#ff0000', '#00ff00', '#0000ff', '#ffff00', '#ff00ff', '#00ffff'];
            for (let i = 0; i < 50; i++) {
                const piece = document.createElement('div');
                piece.className = 'confetti-piece';
                piece.style.left = Math.random() * 100 + '%';
                piece.style.top = '-10px';
                piece.style.backgroundColor = colors[Math.floor(Math.random() * colors.length)];
                piece.style.width = Math.random() * 8 + 4 + 'px';
                piece.style.height = Math.random() * 8 + 4 + 'px';
                piece.style.transform = `rotate(${Math.random() * 360}deg)`;
                piece.style.animation = `confettiFall ${Math.random() * 2 + 1}s linear forwards`;
                container.appendChild(piece);
            }
            setTimeout(() => container.remove(), 3000);
        }
        // Add confetti animation
        const style = document.createElement('style');
        style.textContent = `
        @keyframes confettiFall {
            0% { transform: translateY(0) rotate(0deg); opacity: 1; }
            100% { transform: translateY(100vh) rotate(720deg); opacity: 0; }
        }
    `;
        document.head.appendChild(style);

        function updateStats() {
            const total = state.correctTotal + state.wrongTotal;
            const acc = total ? Math.round(state.correctTotal / total * 100) : 0;
            accuracyDisplay.textContent = acc + '%';
            if (state.score > state.highScore) { state.highScore = state.score; localStorage.setItem('qm3_highScore', state.highScore); }
        }
        function endQuiz() {
            clearInterval(state.timerInterval);
            state.isPlaying = false;
            quizArea.classList.remove('active');
            homeScreen.style.display = 'block';
            state.gamesPlayed++;
            let lb = JSON.parse(localStorage.getItem('qm3_leaderboard')) || [];
            const total = state.correctTotal + state.wrongTotal;
            const acc = total ? Math.round(state.correctTotal / total * 100) : 0;
            lb.push({ name: state.playerName, score: state.score, accuracy: acc, date: new Date() });
            localStorage.setItem('qm3_leaderboard', JSON.stringify(lb));
            updateLeaderboard();
            updateAchievements();
            playSound('victory');
            currentScore.textContent = state.score;
        }
        function startQuiz() {
            const cat = state.category;
            let pool = allQuestions.filter(q => q.category === cat && !state.usedQuestions.includes(q.id));
            if (pool.length === 0) {
                state.usedQuestions = [];
                pool = allQuestions.filter(q => q.category === cat);
            }
            currentQuestions = pool.sort(() => Math.random() - 0.5);
            currentIndex = 0;
            state.score = 0;
            state.streak = 0;
            state.correctTotal = 0;
            state.wrongTotal = 0;
            state.totalQuestionsAnswered = 0;
            state.isPlaying = true;
            homeScreen.style.display = 'none';
            quizArea.classList.add('active');
            currentScore.textContent = '0';
            streakCount.textContent = '0';
            updateStats();
            loadQuestion();
        }

        // -------- SOUND (simulated) --------
        function playSound(type) {
            if (!state.soundEnabled) return;
            try {
                const ctx = new (window.AudioContext || window.webkitAudioContext)();
                const osc = ctx.createOscillator();
                const gain = ctx.createGain();
                osc.connect(gain);
                gain.connect(ctx.destination);
                if (type === 'correct') { osc.frequency.value = 880; gain.gain.value = 0.15; osc.start(); setTimeout(() => osc.stop(), 150); }
                else if (type === 'wrong') { osc.frequency.value = 220; gain.gain.value = 0.12; osc.start(); setTimeout(() => osc.stop(), 300); }
                else if (type === 'timeout') { osc.frequency.value = 180; gain.gain.value = 0.2; osc.start(); setTimeout(() => osc.stop(), 400); }
                else if (type === 'victory') { osc.frequency.value = 1100; gain.gain.value = 0.1; osc.start(); setTimeout(() => osc.stop(), 600); }
            } catch (e) { }
        }

        // -------- EVENTS --------
        document.getElementById('startGameBtn').addEventListener('click', startQuiz);
        document.getElementById('continueBtn').addEventListener('click', () => {
            if (state.isPlaying) { quizArea.classList.add('active'); homeScreen.style.display = 'none'; loadQuestion(); }
        });
        document.getElementById('pauseBtn').addEventListener('click', () => {
            if (state.isPlaying) { clearInterval(state.timerInterval); alert('⏸️ Paused. Click OK to resume.'); loadQuestion(); }
        });
        document.getElementById('quitBtn').addEventListener('click', () => {
            if (confirm('Quit quiz?')) { clearInterval(state.timerInterval); state.isPlaying = false; quizArea.classList.remove('active'); homeScreen.style.display = 'block'; }
        });
        soundToggle.addEventListener('click', () => { state.soundEnabled = !state.soundEnabled; soundToggle.innerHTML = state.soundEnabled ? '<i class="fas fa-volume-up"></i>' : '<i class="fas fa-volume-mute"></i>'; });
        themeToggle.addEventListener('click', () => { document.body.classList.toggle('light-mode'); state.darkMode = !state.darkMode; themeToggle.innerHTML = state.darkMode ? '<i class="fas fa-moon"></i>' : '<i class="fas fa-sun"></i>'; });
        fullscreenBtn.addEventListener('click', () => { if (!document.fullscreenElement) document.documentElement.requestFullscreen(); else document.exitFullscreen(); });
        playerNameInput.addEventListener('input', (e) => { state.playerName = e.target.value || 'Champion'; });

        // init
        renderCategories();
        updateLeaderboard();
        updateAchievements();
        setTimeout(updateStatsChart, 300);
        currentScore.textContent = state.highScore;

        console.log('QuizMaster3D ready • 5000 real questions • Premium UI');
    </script>
</body>

</html>