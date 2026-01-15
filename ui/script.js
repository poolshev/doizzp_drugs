window.addEventListener('message', function(event) {
    if (event.data.action === 'openTable') {
        document.getElementById('table-ui').style.display = 'block';
    }
});

document.getElementById('close').addEventListener('click', function() {
    fetch('https://drugSales/close', { method: 'POST' });
    document.getElementById('table-ui').style.display = 'none';
});