fetch("http://172.20.10.13:8000/storage/phones/ebdSSAt0SXrPPnYbSODyyDdCwRo6NtEcHnLsH0gJ.jpg")
  .then(r => console.log(r.status))
  .catch(e => console.error(e));