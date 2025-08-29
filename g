<!DOCTYPE html>
<html lang="tr">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Tanışma Oyunu</title>
  <style>
    body {
      display: flex;
      justify-content: center;
      align-items: center;
      height: 100vh;
      background: white;
      font-family: Arial, sans-serif;
      text-align: center;
    }
    .screen {
      display: none;
      flex-direction: column;
      gap: 20px;
    }
    button {
      font-size: 1.5rem;
      padding: 15px 30px;
      border: none;
      border-radius: 15px;
      background: pink;
      cursor: pointer;
      transition: 0.3s;
    }
    button:hover {
      background: hotpink;
      color: white;
    }
    canvas {
      border: 2px solid pink;
      background: #fdfdfd;
    }
    .controls {
      display: grid;
      grid-template-columns: 60px 60px 60px;
      grid-template-rows: 60px 60px;
      gap: 10px;
      justify-content: center;
      margin-top: 10px;
    }
    .controls button {
      font-size: 1.2rem;
      padding: 10px;
    }
    .heart {
      font-size: 3rem;
    }
  </style>
</head>
<body>
  <!-- Aşama 1 -->
  <div id="step1" class="screen" style="display: flex;">
    <button onclick="nextStep(2)">Merhaba </button>
  </div>

  <!-- Aşama 2 -->
  <div id="step2" class="screen">
    <p>Sana küçük bir oyun hazırladım 🙂</p>
    <button onclick="nextStep(3)">Devam Et</button>
  </div>

  <!-- Aşama 3 (Labirent) -->
  <div id="step3" class="screen">
    <p>🌀 Labirenti geç ve kalbe ulaş!</p>
    <canvas id="maze" width="300" height="300"></canvas>
    <p>
      
    </p>
    <div class="controls">
      <div></div>
      <button onclick="movePlayerMobile('up')">⬆️</button>
      <div></div>
      <button onclick="movePlayerMobile('left')">⬅️</button>
      <button onclick="movePlayerMobile('down')">⬇️</button>
      <button onclick="movePlayerMobile('right')">➡️</button>
    </div>
  </div>

  <!-- Aşama 4 (Final) -->
  <div id="step4" class="screen">
    <div class="heart">❤️</div>
    <p>Tanışmak ister misin?</p>
    <button onclick="showResult(true)">Evet 😊</button>
    <button onclick="showResult(false)">Hayır 🙃</button>
    <p id="result"></p>
  </div>

  <script>
    function nextStep(n) {
      document.querySelectorAll('.screen').forEach(s => s.style.display = 'none');
      document.getElementById('step' + n).style.display = 'flex';
      if (n === 3) initMaze();
    }

    // Labirent Basit
    const tileSize = 30;
    const mazeLayout = [
      "##########",
      "#        #",
      "#  ####  #",
      "#     #  #",
      "# ### #  #",
      "#   #   E#",
      "##########"
    ];

    let player = {x:1, y:1};
    let exit = {x:8, y:5};
    let ctx;

    function initMaze() {
      const canvas = document.getElementById("maze");
      ctx = canvas.getContext("2d");
      drawMaze();
      document.addEventListener("keydown", movePlayerKey);
    }

    function drawMaze() {
      ctx.clearRect(0,0,300,300);
      for (let y=0; y<mazeLayout.length; y++) {
        for (let x=0; x<mazeLayout[y].length; x++) {
          if (mazeLayout[y][x] === "#") {
            ctx.fillStyle = "black";
            ctx.fillRect(x*tileSize, y*tileSize, tileSize, tileSize);
          }
        }
      }
      ctx.font = "24px Arial";
      ctx.fillText("🟣", player.x*tileSize+4, player.y*tileSize+24);
      ctx.fillText("❤️", exit.x*tileSize+4, exit.y*tileSize+24);
    }

    function movePlayer(dx, dy) {
      let newX = player.x + dx;
      let newY = player.y + dy;
      if (mazeLayout[newY][newX] !== "#") {
        player.x = newX;
        player.y = newY;
      }
      drawMaze();
      if (player.x === exit.x && player.y === exit.y) {
        nextStep(4);
      }
    }

    function movePlayerKey(e) {
      if (e.key === "ArrowUp") movePlayer(0,-1);
      if (e.key === "ArrowDown") movePlayer(0,1);
      if (e.key === "ArrowLeft") movePlayer(-1,0);
      if (e.key === "ArrowRight") movePlayer(1,0);
    }

    function movePlayerMobile(dir) {
      if (dir === "up") movePlayer(0,-1);
      if (dir === "down") movePlayer(0,1);
      if (dir === "left") movePlayer(-1,0);
      if (dir === "right") movePlayer(1,0);
    }

    function showResult(choice) {
      let result = document.getElementById("result");
      if (choice) {
        result.innerHTML = "<span style='font-size:3rem;'>❤️</span>";
      } else {
        result.textContent = "Tamam 🙂";
      }
    }
  </script>
</body>
</html>

