const QRCode = require('qrcode');

const url = 'https://ahmedmaherelsaeidi.vercel.app/'; // Replace with your desired URL

QRCode.toFile('qrcode2.png', url, {
  color: {
    dark: '#000',  // Black dots
    light: '#fff'  // White background
  }
}, function (err) {
  if (err) return console.error('Error generating QR code:', err);
  console.log('QR code saved to qrcode.png');
});