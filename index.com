<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Kalkulator Pro Saya</title>
    <style>
        /* CSS: Tampilan Dark Mode Mewah */
        body {
            background-color: #1c1c1c;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            margin: 0;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        .calculator {
            width: 320px;
            background-color: #000;
            padding: 20px;
            border-radius: 30px;
            box-shadow: 0 20px 50px rgba(0,0,0,0.5);
        }

        #display {
            width: 100%;
            height: 100px;
            background: none;
            border: none;
            color: white;
            text-align: right;
            font-size: 50px;
            padding: 10px;
            box-sizing: border-box;
            outline: none;
            margin-bottom: 10px;
        }

        .buttons {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 12px;
        }

        button {
            height: 65px;
            width: 65px;
            border-radius: 50%;
            border: none;
            font-size: 24px;
            font-weight: 500;
            cursor: pointer;
            transition: filter 0.2s;
        }

        button:active {
            filter: brightness(1.5);
        }

        /* Warna Tombol */
        .btn-number { background-color: #333; color: white; }
        .btn-operator { background-color: #ff9f0a; color: white; }
        .btn-special { background-color: #a5a5a5; color: black; }
        
        .zero {
            grid-column: span 2;
            width: 142px;
            border-radius: 40px;
            text-align: left;
            padding-left: 25px;
        }
    </style>
</head>
<body>

<div class="calculator">
    <input type="text" id="display" placeholder="0" readonly>
    <div class="buttons">
        <button class="btn-special" onclick="clearDisplay()">AC</button>
        <button class="btn-special" onclick="deleteLast()">DEL</button>
        <button class="btn-special" onclick="appendToDisplay('%')">%</button>
        <button class="btn-operator" onclick="appendToDisplay('/')">÷</button>
        
        <button class="btn-number" onclick="appendToDisplay('7')">7</button>
        <button class="btn-number" onclick="appendToDisplay('8')">8</button>
        <button class="btn-number" onclick="appendToDisplay('9')">9</button>
        <button class="btn-operator" onclick="appendToDisplay('*')">×</button>
        
        <button class="btn-number" onclick="appendToDisplay('4')">4</button>
        <button class="btn-number" onclick="appendToDisplay('5')">5</button>
        <button class="btn-number" onclick="appendToDisplay('6')">6</button>
        <button class="btn-operator" onclick="appendToDisplay('-')">−</button>
        
        <button class="btn-number" onclick="appendToDisplay('1')">1</button>
        <button class="btn-number" onclick="appendToDisplay('2')">2</button>
        <button class="btn-number" onclick="appendToDisplay('3')">3</button>
        <button class="btn-operator" onclick="appendToDisplay('+')">+</button>
        
        <button class="btn-number zero" onclick="appendToDisplay('0')">0</button>
        <button class="btn-number" onclick="appendToDisplay('.')">.</button>
        <button class="btn-operator" onclick="calculate()">=</button>
    </div>
</div>

<script>
    const display = document.getElementById('display');

    // Menambah angka/simbol ke layar
    function appendToDisplay(input) {
        display.value += input;
    }

    // Menghapus semua (AC)
    function clearDisplay() {
        display.value = "";
    }

    // Menghapus satu karakter terakhir (DEL)
    function deleteLast() {
        display.value = display.value.slice(0, -1);
    }

    // Menghitung hasil
    function calculate() {
        try {
            // Kita ganti simbol visual ke simbol matematika asli
            let expression = display.value.replace('×', '*').replace('÷', '/');
            display.value = eval(expression);
        } catch (error) {
            display.value = "Error";
            setTimeout(clearDisplay, 1500); // Reset otomatis setelah 1.5 detik jika error
        }
    }
</script>

</body>
</html>
