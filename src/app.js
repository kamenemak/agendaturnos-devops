// Muestra el estado general consultando la ruta de verificación
const estado = document.getElementById('estado');
fetch('verificacion.html', { cache: 'no-store' })
  .then(r => {
    if (!r.ok) throw new Error(r.status);
    estado.textContent = 'Estado del servicio: operativo';
    estado.classList.add('ok');
  })
  .catch(() => {
    estado.textContent = 'Estado del servicio: no disponible';
    estado.classList.add('error');
  });
