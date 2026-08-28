<!DOCTYPE html>
<html lang="th">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>โปรแกรมคำนวณวินเลข & ชุดตัวเลขพิเศษ (วันพีชสไตล์)</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link href="https://fonts.googleapis.com/css2?family=Sarabun:wght@400;500;600;700&display=swap" rel="stylesheet">
    <style>
        body { 
            font-family: 'Sarabun', sans-serif;
            background-image: url('watermarked_img_2362999712063653014.jpg');
            background-size: cover;
            background-position: center;
            background-attachment: fixed;
        }
    </style>
</head>
<body class="min-h-screen p-4 bg-pink-100 flex items-center justify-center">

    <!-- โครงสร้างหลักแบบ 2 คอลัมน์ (ซ้าย: โปรแกรมวินเลข / ขวา: ชุดตัวเลขพิเศษ) -->
    <div class="w-full max-w-7xl flex flex-col lg:flex-row gap-6 items-start justify-center">
        
        <!-- คอลัมน์ซ้าย: โปรแกรมคำนวณวินเลขหลัก -->
        <div class="w-full lg:w-7/12 bg-white/95 backdrop-blur-md rounded-2xl shadow-2xl p-6 space-y-6 border-4 border-pink-300">
            <div class="text-center">
                <h1 class="text-2xl font-bold text-red-500 drop-shadow-sm">🏴‍☠️ โปรแกรมคำนวณวินเลข ⚓</h1>
                <p class="text-sm text-gray-500 mt-1">พิมพ์ตัวเลขด้านล่างเพื่อคำนวณแบบ Real-time</p>
            </div>

            <div class="border-2 border-pink-300 rounded-xl p-3 bg-pink-50/70 shadow-inner">
                <label class="block text-center text-pink-700 font-semibold mb-2">💎 ใส่ตัวเลข 💎</label>
                <textarea id="numbersInput" oninput="calculate()" rows="3" class="w-full p-3 bg-white rounded-lg border border-pink-200 focus:outline-none focus:ring-2 focus:ring-pink-400 text-gray-700 text-lg resize-none shadow-sm" placeholder="พิมพ์หรือวางตัวเลขลงที่นี่ เช่น 1234"></textarea>
                <div id="warningMessage" class="text-red-500 text-sm text-center font-medium mt-1 min-h-[20px]"></div>
            </div>

            <div class="flex flex-wrap justify-center gap-3">
                <button onclick="resetForm()" class="bg-red-400 hover:bg-red-500 text-white font-medium px-6 py-2 rounded-full shadow-md transition transform hover:scale-105">🔄 เริ่มใหม่</button>
                <button onclick="alert('ฟังก์ชันปักหลักยังไม่เปิดใช้งาน')" class="bg-amber-500 hover:bg-amber-600 text-white font-medium px-6 py-2 rounded-full shadow-md transition transform hover:scale-105 flex items-center gap-1">🧭 ปักหลัก ▾</button>
            </div>

            <div class="space-y-4">
                <div class="border border-pink-100 rounded-xl border-l-8 border-l-red-400 p-4 bg-white/90 shadow-md">
                    <div class="flex justify-between items-center mb-2">
                        <span class="font-bold text-gray-700">🍖 วิน 2 ตัว ไม่รวมเบิ้ล <span id="count-2-norm" class="text-sm text-red-500 font-normal">(0 ชุด)</span></span>
                        <button onclick="copyToClipboard('result-2-norm')" class="bg-red-400 hover:bg-red-500 text-white text-sm px-4 py-1.5 rounded-full shadow transition">📋 คัดลอก</button>
                    </div>
                    <div id="result-2-norm" class="text-gray-600 text-sm min-h-[30px] break-all bg-red-50/40 p-3 rounded-lg border border-red-100"></div>
                </div>

                <div class="border border-emerald-100 rounded-xl border-l-8 border-l-emerald-400 p-4 bg-white/90 shadow-md">
                    <div class="flex justify-between items-center mb-2">
                        <span class="font-bold text-gray-700">🍊 วิน 2 ตัว รวมเบิ้ล <span id="count-2-double" class="text-sm text-emerald-600 font-normal">(0 ชุด)</span></span>
                        <button onclick="copyToClipboard('result-2-double')" class="bg-emerald-400 hover:bg-emerald-500 text-white text-sm px-4 py-1.5 rounded-full shadow transition">📋 คัดลอก</button>
                    </div>
                    <div id="result-2-double" class="text-gray-600 text-sm min-h-[30px] break-all bg-emerald-50/40 p-3 rounded-lg border border-emerald-100"></div>
                </div>

                <div class="border border-pink-100 rounded-xl border-l-8 border-l-red-400 p-4 bg-white/90 shadow-md">
                    <div class="flex justify-between items-center mb-2">
                        <span class="font-bold text-gray-700">🗡️ วิน 3 ตัว ไม่รวมเบิ้ล <span id="count-3-norm" class="text-sm text-red-500 font-normal">(0 ชุด)</span></span>
                        <button onclick="copyToClipboard('result-3-norm')" class="bg-red-400 hover:bg-red-500 text-white text-sm px-4 py-1.5 rounded-full shadow transition">📋 คัดลอก</button>
                    </div>
                    <div id="result-3-norm" class="text-gray-600 text-sm min-h-[30px] break-all bg-red-50/40 p-3 rounded-lg border border-pink-100"></div>
                </div>

                <div class="border border-emerald-100 rounded-xl border-l-8 border-l-emerald-400 p-4 bg-white/90 shadow-md">
                    <div class="flex justify-between items-center mb-2">
                        <span class="font-bold text-gray-700">👒 วิน 3 ตัว รวมเบิ้ล (เอาตอง) <span id="count-3-tong-ham" class="text-sm text-emerald-600 font-normal">(0 ชุด)</span></span>
                        <button onclick="copyToClipboard('result-3-tong-ham')" class="bg-emerald-400 hover:bg-emerald-500 text-white text-sm px-4 py-1.5 rounded-full shadow transition">📋 คัดลอก</button>
                    </div>
                    <div id="result-3-tong-ham" class="text-gray-600 text-sm min-h-[30px] break-all bg-emerald-50/40 p-3 rounded-lg border border-emerald-100"></div>
                </div>

                <div class="border border-emerald-100 rounded-xl border-l-8 border-l-emerald-400 p-4 bg-white/90 shadow-md">
                    <div class="flex justify-between items-center mb-2">
                        <span class="font-bold text-gray-700">🌸 วิน 3 ตัว รวมหาม (ไม่เอาตอง) <span id="count-3-ham" class="text-sm text-emerald-600 font-normal">(0 ชุด)</span></span>
                        <button onclick="copyToClipboard('result-3-ham')" class="bg-emerald-400 hover:bg-emerald-500 text-white text-sm px-4 py-1.5 rounded-full shadow transition">📋 คัดลอก</button>
                    </div>
                    <div id="result-3-ham" class="text-gray-600 text-sm min-h-[30px] break-all bg-emerald-50/40 p-3 rounded-lg border border-emerald-100"></div>
                </div>
            </div>
        </div>

        <!-- คอลัมน์ขวา: ชุดตัวเลขพิเศษ (Sidebar) -->
        <div class="w-full lg:w-5/12 bg-white/95 backdrop-blur-md rounded-2xl shadow-2xl p-6 space-y-4 border-4 border-amber-300 max-h-[85vh] overflow-y-auto">
            <div class="text-center sticky top-0 bg-white/90 py-2 border-b border-amber-200">
                <h2 class="text-xl font-bold text-amber-600">⭐ ชุดตัวเลขพิเศษ & สูตรเด็ด ⭐</h2>
            </div>

            <!-- ฟังก์ชันช่วยสร้างกล่องข้อมูลพร้อมปุ่มคัดลอก -->
            <div class="space-y-3 text-sm">
                <!-- ชุดหาม -->
                <div class="p-3 bg-amber-50 rounded-xl border border-amber-200 shadow-sm">
                    <div class="flex justify-between items-center mb-1">
                        <span class="font-bold text-amber-700">🔹 ชุดหาม</span>
                        <button onclick="copyText('set-ham')" class="text-xs bg-amber-400 hover:bg-amber-500 text-white px-3 py-1 rounded-full shadow">คัดลอก</button>
                    </div>
                    <div id="set-ham" class="text-gray-600 break-all bg-white p-2 rounded border border-amber-100 text-xs leading-relaxed">
                        010 020 030 040 050 060 070 080 090, 101 121 131 141 151 161 171 181 191, 202 212 232 242 252 262 272 282 292, 303 313 323 343 353 363 373 383 393, 404 414 424 434 454 464 474 484 494, 505 515 525 535 545 565 575 585 595, 606 616 626 636 646 656 676 686 696, 707 717 727 737 747 757 767 787 797, 808 818 828 838 848 858 868 878 898, 909 919 929 939 949 959 969 979 989
                    </div>
                </div>

                <!-- ชุดเบิ้ลหน้า -->
                <div class="p-3 bg-pink-50 rounded-xl border border-pink-200 shadow-sm">
                    <div class="flex justify-between items-center mb-1">
                        <span class="font-bold text-pink-700">🔹 ชุดเบิ้ลหน้า</span>
                        <button onclick="copyText('set-double-front')" class="text-xs bg-pink-400 hover:bg-pink-500 text-white px-3 py-1 rounded-full shadow">คัดลอก</button>
                    </div>
                    <div id="set-double-front" class="text-gray-600 break-all bg-white p-2 rounded border border-pink-100 text-xs leading-relaxed">
                        001 002 003 004 005 006 007 008 009, 110 112 113 114 115 116 117 118 119, 220 221 223 224 225 226 227 228 229, 330 331 332 334 335 336 337 338 339, 440 441 442 443 445 446 447 448 449, 550 551 552 553 554 556 557 558 559, 660 661 662 663 664 665 667 668 669, 770 771 772 773 774 775 776 778 779, 880 881 882 883 884 885 886 887 889, 990 991 992 993 994 995 996 997 998
                    </div>
                </div>

                <!-- ชุดเบิ้ลหลัง -->
                <div class="p-3 bg-emerald-50 rounded-xl border border-emerald-200 shadow-sm">
                    <div class="flex justify-between items-center mb-1">
                        <span class="font-bold text-emerald-700">🔹 ชุดเบิ้ลหลัง</span>
                        <button onclick="copyText('set-double-back')" class="text-xs bg-emerald-400 hover:bg-emerald-500 text-white px-3 py-1 rounded-full shadow">คัดลอก</button>
                    </div>
                    <div id="set-double-back" class="text-gray-600 break-all bg-white p-2 rounded border border-emerald-100 text-xs leading-relaxed">
                        100 200 300 400 500 600 700 800 900, 011 211 311 411 511 611 711 811 911, 022 122 322 422 522 622 722 822 922, 033 133 233 433 533 633 733 833 933, 044 144 244 344 544 644 744 844 944, 055 155 255 355 455 655 755 855 955, 066 166 266 366 466 566 766 866 966, 077 177 277 377 477 577 677 877 977, 088 188 288 388 488 588 688 788 988, 099 199 299 399 499 599 699 799 899
                    </div>
                </div>

                <!-- เลขพี่น้อง -->
                <div class="p-3 bg-purple-50 rounded-xl border border-purple-200 shadow-sm">
                    <div class="flex justify-between items-center mb-1">
                        <span class="font-bold text-purple-700">🔹 เลขพี่น้อง</span>
                        <button onclick="copyText('set-sibling')" class="text-xs bg-purple-400 hover:bg-purple-500 text-white px-3 py-1 rounded-full shadow">คัดลอก</button>
                    </div>
                    <div id="set-sibling" class="text-gray-600 break-all bg-white p-2 rounded border border-purple-100 text-xs">
                        01, 12, 23, 34, 45, 56, 67, 78, 89, 90
                    </div>
                </div>

                <!-- เลขเรียง -->
                <div class="p-3 bg-blue-50 rounded-xl border border-blue-200 shadow-sm">
                    <div class="flex justify-between items-center mb-1">
                        <span class="font-bold text-blue-700">🔹 เลขเรียง</span>
                        <button onclick="copyText('set-sequence')" class="text-xs bg-blue-400 hover:bg-blue-500 text-white px-3 py-1 rounded-full shadow">คัดลอก</button>
                    </div>
                    <div id="set-sequence" class="text-gray-600 break-all bg-white p-2 rounded border border-blue-100 text-xs">
                        012, 123, 234, 345, 456, 567, 678, 789, 890, 901
                    </div>
                </div>

                <!-- เลขเบิ้ล & เลขตอง -->
                <div class="grid grid-cols-1 gap-3">
                    <div class="p-3 bg-yellow-50 rounded-xl border border-yellow-200 shadow-sm">
                        <div class="flex justify-between items-center mb-1">
                            <span class="font-bold text-yellow-700">🔹 เลขเบิ้ล</span>
                            <button onclick="copyText('set-double')" class="text-xs bg-yellow-500 hover:bg-yellow-600 text-white px-3 py-1 rounded-full shadow">คัดลอก</button>
                        </div>
                        <div id="set-double" class="text-gray-600 break-all bg-white p-2 rounded border border-yellow-100 text-xs">
                            00, 11, 22, 33, 44, 55, 66, 77, 88, 99
                        </div>
                    </div>

                    <div class="p-3 bg-rose-50 rounded-xl border border-rose-200 shadow-sm">
                        <div class="flex justify-between items-center mb-1">
                            <span class="font-bold text-rose-700">🔹 เลขตอง</span>
                            <button onclick="copyText('set-tong')" class="text-xs bg-rose-400 hover:bg-rose-500 text-white px-3 py-1 rounded-full shadow">คัดลอก</button>
                        </div>
                        <div id="set-tong" class="text-gray-600 break-all bg-white p-2 rounded border border-rose-100 text-xs">
                            000, 111, 222, 333, 444, 555, 666, 777, 888, 999
                        </div>
                    </div>
                </div>

                <!-- เลขสิบแต้ม & เลขผัวเมีย & เลขชู้ -->
                <div class="p-3 bg-indigo-50 rounded-xl border border-indigo-200 shadow-sm">
                    <div class="flex justify-between items-center mb-1">
                        <span class="font-bold text-indigo-700">🔹 เลขสิบแต้ม</span>
                        <button onclick="copyText('set-ten')" class="text-xs bg-indigo-400 hover:bg-indigo-500 text-white px-3 py-1 rounded-full shadow">คัดลอก</button>
                    </div>
                    <div id="set-ten" class="text-gray-600 break-all bg-white p-2 rounded border border-indigo-100 text-xs">
                        10, 28, 46, 19, 37, 55
                    </div>
                </div>

                <div class="p-3 bg-teal-50 rounded-xl border border-teal-200 shadow-sm">
                    <div class="flex justify-between items-center mb-1">
                        <span class="font-bold text-teal-700">🔹 เลขผัวเมีย</span>
                        <button onclick="copyText('set-couple')" class="text-xs bg-teal-400 hover:bg-teal-500 text-white px-3 py-1 rounded-full shadow">คัดลอก</button>
                    </div>
                    <div id="set-couple" class="text-gray-600 break-all bg-white p-2 rounded border border-teal-100 text-xs">
                        02, 13, 24, 35, 46, 57, 68, 79, 80, 91
                    </div>
                </div>

                <div class="p-3 bg-orange-50 rounded-xl border border-orange-200 shadow-sm">
                    <div class="flex justify-between items-center mb-1">
                        <span class="font-bold text-orange-700">🔹 เลขชู้</span>
                        <button onclick="copyText('set-shu')" class="text-xs bg-orange-400 hover:bg-orange-500 text-white px-3 py-1 rounded-full shadow">คัดลอก</button>
                    </div>
                    <div id="set-shu" class="text-gray-600 break-all bg-white p-2 rounded border border-orange-100 text-xs">
                        13, 14, 25, 36, 47, 58, 69, 81, 92
                    </div>
                </div>
            </div>
        </div>

    </div>

    <!-- Script สำหรับคำนวณและคัดลอก -->
    <script>
        function calculate() {
            let input = document.getElementById('numbersInput').value;
            let rawDigits = input.replace(/[^0-9]/g, '').split('').filter(Boolean);
            let warningEl = document.getElementById('warningMessage');

            if (rawDigits.length === 0) {
                warningEl.innerText = '';
                resetResults();
                return;
            }

            let uniqueDigits = [...new Set(rawDigits)];
            if (uniqueDigits.length !== rawDigits.length) {
                warningEl.innerText = '⚠️ มีตัวเลขซ้ำกัน ระบบจะไม่ทำการคำนวณ กรุณาใส่ตัวเลขที่ไม่ซ้ำกัน';
                resetResults();
                return;
            } else {
                warningEl.innerText = '';
            }

            let arr = uniqueDigits;
            if (arr.length < 2) {
                resetResults();
                return;
            }

            let res2Norm = [];
            for (let i = 0; i < arr.length; i++) {
                for (let j = i + 1; j < arr.length; j++) {
                    res2Norm.push(arr[i] + arr[j]);
                }
            }

            let res2Double = [];
            for (let i = 0; i < arr.length; i++) {
                for (let j = i; j < arr.length; j++) {
                    res2Double.push(arr[i] + arr[j]);
                }
            }

            let res3Norm = [];
            for (let i = 0; i < arr.length; i++) {
                for (let j = i + 1; j < arr.length; j++) {
                    for (let k = j + 1; k < arr.length; k++) {
                        res3Norm.push(arr[i] + arr[j] + arr[k]);
                    }
                }
            }

            let res3TongHam = [];
            let res3Ham = [];
            for (let i = 0; i < arr.length; i++) {
                for (let j = i; j < arr.length; j++) {
                    for (let k = j; k < arr.length; k++) {
                        let numStr = arr[i] + arr[j] + arr[k];
                        res3TongHam.push(numStr);
                        if (!(i === j && j === k)) {
                            res3Ham.push(numStr);
                        }
                    }
                }
            }

            document.getElementById('result-2-norm').innerText = res2Norm.join(', ');
            document.getElementById('count-2-norm').innerText = `(${res2Norm.length} ชุด)`;

            document.getElementById('result-2-double').innerText = res2Double.join(', ');
            document.getElementById('count-2-double').innerText = `(${res2Double.length} ชุด)`;

            document.getElementById('result-3-norm').innerText = res3Norm.join(', ');
            document.getElementById('count-3-norm').innerText = `(${res3Norm.length} ชุด)`;

            document.getElementById('result-3-tong-ham').innerText = res3TongHam.join(', ');
            document.getElementById('count-3-tong-ham').innerText = `(${res3TongHam.length} ชุด)`;

            document.getElementById('result-3-ham').innerText = res3Ham.join(', ');
            document.getElementById('count-3-ham').innerText = `(${res3Ham.length} ชุด)`;
        }

        function resetResults() {
            let boxes = ['result-2-norm', 'result-2-double', 'result-3-norm', 'result-3-tong-ham', 'result-3-ham'];
            let counts = ['count-2-norm', 'count-2-double', 'count-3-norm', 'count-3-tong-ham', 'count-3-ham'];
            
            boxes.forEach(id => document.getElementById(id).innerText = '');
            counts.forEach(id => document.getElementById(id).innerText = '(0 ชุด)');
        }

        function resetForm() {
            document.getElementById('numbersInput').value = '';
            document.getElementById('warningMessage').innerText = '';
            resetResults();
        }

        function copyToClipboard(elementId) {
            let text = document.getElementById(elementId).innerText;
            if (!text) {
                alert('ไม่มีข้อมูลให้คัดลอก');
                return;
            }
            navigator.clipboard.writeText(text).then(() => {
                alert('คัดลอกสำเร็จแล้ว! 🏴‍☠️');
            });
        }

        function copyText(elementId) {
            let text = document.getElementById(elementId).innerText;
            navigator.clipboard.writeText(text).then(() => {
                alert('คัดลอกชุดตัวเลขสำเร็จแล้ว! ✨');
            });
        }
    </script>
</body>
</html>
