<%-- DEV 확인용 (개발 끝나면 삭제 가능) --%>
<%= "DEV_MARKER profile.jsp @ " + new java.util.Date() %>

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>첫 번째 포트폴리오</title>

<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    background-color: #f6f6fa;
    color: #2f3640;
    font-family: 'Malgun Gothic', sans-serif;
    display: flex;
    flex-direction: column;
    align-items: center;
    padding: 50px;
}

#profile-card {
    background: white;
    padding: 40px;
    border-radius: 20px;
    box-shadow: 0 10px 20px rgba(0,0,0,0.1);
    display: flex;
    flex-direction: column;
    gap: 30px;
    align-items: center;
    width: 100%;
    max-width: 600px;
}

.photo-area {
    width: 120px;
    height: 120px;
    background: #dcdde1;
    border-radius: 50%;
    display: flex;
    justify-content: center;
    align-items: center;
    font-weight: bold;
}

button {
    background: #448aff;
    color: white;
    border: none;
    padding: 10px 20px;
    border-radius: 5px;
    cursor: pointer;
    margin-top: 15px;
}
</style>
</head>

<body>

<header>
    <h1>My Coding Journey</h1>
</header>

<main>
<article id="profile-card">

    <div class="photo-area">PHOTO</div>

    <div class="info-area">
        <h2>HMN</h2>
        <p>열심히 배우는 개발자</p>

        <button id="msg-btn">오늘의 한마디</button>
        <p id="display-msg"></p>
    </div>

</article>

<section id="skills">
    <h3>My Skill</h3>
    <ul>
        <li>HTML5 / CSS</li>
        <li>JavaScript</li>
        <li>JAVA / JSP / SPRING</li>
    </ul>
</section>
</main>

<footer>
    <p>&copy; 2026 HMN develop portfolio</p>
</footer>

<script>
document.addEventListener("DOMContentLoaded", function () {

    const msgBtn = document.getElementById('msg-btn');
    const displayArea = document.getElementById('display-msg');

    const messages = [
        "오늘은 HTML로 서버 돌리는 날 😎",
        "에러는 힌트다 🔍",
        "꾸준함이 포트폴리오를 만든다 💪",
        "봄봄봄 🌸",
        "여름이 온다 ☀"
    ];

    const colors = ["#448aff", "#e84118", "#4cd137", "#8c7ae6", "#fbc531"];

    let lastIndex = -1;
    let typing = false;

    function getRandomIndex() {
        if (messages.length <= 1) return 0;
        let idx;
        do {
            idx = Math.floor(Math.random() * messages.length);
        } while (idx === lastIndex);
        lastIndex = idx;
        return idx;
    }

    function typeEffect(text) {
        typing = true;
        displayArea.innerText = "";
        let i = 0;

        const timer = setInterval(() => {
            displayArea.innerText += text[i];
            i++;

            if (i === text.length) {
                clearInterval(timer);
                typing = false;
            }
        }, 40);
    }

    msgBtn.addEventListener('click', function () {

        if (typing) return;

        const randomIndex = getRandomIndex();
        const randomColor = colors[Math.floor(Math.random() * colors.length)];

        displayArea.style.color = randomColor;
        displayArea.style.fontWeight = "bold";

        typeEffect(messages[randomIndex]);
    });

});
</script>

</body>
</html>