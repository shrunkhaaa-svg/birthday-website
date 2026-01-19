<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>A Day in Your World 💗</title>
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;600;700&display=swap" rel="stylesheet">
  <style>
    * { box-sizing: border-box; margin: 0; padding: 0; }
    body {
      font-family: 'Inter', sans-serif;
      background: linear-gradient(180deg, #fdeff9, #ecfdf5);
      color: #1f2937;
      overflow-x: hidden;
    }
    section {
      min-height: 100vh;
      padding: 60px 20px;
      display: flex;
      align-items: center;
      justify-content: center;
      text-align: center;
    }
    .card {
      background: rgba(255,255,255,0.85);
      backdrop-filter: blur(10px);
      border-radius: 24px;
      padding: 40px 30px;
      max-width: 720px;
      width: 100%;
      box-shadow: 0 20px 50px rgba(0,0,0,0.12);
      animation: float 6s ease-in-out infinite;
    }
    @keyframes float {
      0%,100% { transform: translateY(0); }
      50% { transform: translateY(-10px); }
    }
    h1 {
      font-size: 3rem;
      margin-bottom: 16px;
    }
    h2 {
      font-size: 2rem;
      margin-bottom: 12px;
    }
    p {
      font-size: 1.1rem;
      line-height: 1.8;
    }
    .soft { color: #ec4899; font-weight: 600; }
    .btn {
      margin-top: 25px;
      padding: 14px 36px;
      border-radius: 999px;
      border: none;
      background: #ec4899;
      color: white;
      font-size: 1rem;
      cursor: pointer;
      transition: transform 0.3s ease, box-shadow 0.3s ease;
    }
    .btn:hover {
      transform: translateY(-2px) scale(1.05);
      box-shadow: 0 12px 30px rgba(236,72,153,0.4);
    }
    .notif {
      background: white;
      border-radius: 18px;
      padding: 16px 20px;
      margin: 12px 0;
      box-shadow: 0 8px 20px rgba(0,0,0,0.08);
      animation: pop 0.6s ease forwards;
    }
    @keyframes pop {
      from { transform: scale(0.9); opacity: 0; }
      to { transform: scale(1); opacity: 1; }
    }
    .memories {
      display: grid;
      grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
      gap: 20px;
      margin-top: 20px;
    }
    .memory {
      background: #fff;
      padding: 20px;
      border-radius: 18px;
      box-shadow: 0 10px 25px rgba(0,0,0,0.1);
      transform: rotate(-1deg);
      transition: transform 0.3s ease;
    }
    .memory:hover { transform: rotate(1deg) scale(1.03); }
    footer {
      padding: 30px;
      text-align: center;
      font-size: 0.95rem;
      color: #6b7280;
    }
  </style>
</head>
<body>

  <!-- Morning -->
  <section>
    <div class="card">
      <h1>good morning ☀️</h1>
      <p>
        today is not just another day.<br>
        it’s <span class="soft">your birthday</span>.
      </p>
      <button class="btn" onclick="document.getElementById('notif').scrollIntoView({behavior:'smooth'});">
        start your day →
      </button>
    </div>
  </section>

  <!-- Notifications -->
  <section id="notif">
    <div class="card">
      <h2>notifications from me 💬</h2>
      <div class="notif">💗 you make my days brighter</div>
      <div class="notif">🎂 happy birthday, my favorite human</div>
      <div class="notif">✨ open this slowly, it’s made with love</div>
    </div>
  </section>

  <!-- Our Story -->
  <section>
    <div class="card">
      <h2>how we became us 🫶</h2>
      <div class="memories">
        <div class="memory">📲 one instagram request</div>
        <div class="memory">🎬 a movie date with a plot twist</div>
        <div class="memory">🍫 brownies & long talks</div>
        <div class="memory">💞 accidentally falling in love</div>
      </div>
    </div>
  </section>

  <!-- Gifts -->
  <section>
    <div class="card">
      <h2>little gifts 🎁</h2>
      <p>
        a puppy soft toy. a ring. a bracelet.<br>
        small things. big feelings.
      </p>
      <button class="btn" onclick="alert('i love you more than words 💖');">open one</button>
    </div>
  </section>

  <!-- Birthday Letter -->
  <section>
    <div class="card">
      <h2>happy birthday 🎂</h2>
      <p>
        thank you for being you.<br>
        for the laughs, the comfort, and the love.<br><br>
        i’m so grateful i get to do life with you.
      </p>
    </div>
  </section>

  <!-- Ending -->
  <section>
    <div class="card">
      <h2>this isn’t the end 🌙</h2>
      <p>
        this story is still being written.<br>
        and i want every chapter with you.
      </p>
    </div>
  </section>

  <footer>
    made with 💗 just for you | 25th january
  </footer>

</body>
</html>
