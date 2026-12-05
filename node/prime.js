// 判断一个数是不是质数
// 用法: node prime.js [n]
function isPrime(n) {
  if (n < 2) return false;
  for (let i = 2; i * i <= n; i++) {
    if (n % i === 0) return false;
  }
  return true;
}

const n = Number(process.argv[2] || 17);
console.log(n, isPrime(n) ? "是质数" : "不是质数");
