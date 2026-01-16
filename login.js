function login() {
    let email = document.getElementById("email").value;
    let password = document.getElementById("password").value;
    let mensaje = document.getElementById("loginError");
    
    // Limpiar mensaje anterior
    mensaje.innerHTML = "";
    mensaje.style.color = "red";

    // 1. MANIPULACIÓN DEL DOM: Cambiar color de fondo del formulario a rojo pálido
    let loginForm = document.getElementById("loginForm");
    loginForm.style.backgroundColor = "#ffeaea"; // Rojo pálido
    loginForm.style.padding = "25px";
    loginForm.style.borderRadius = "8px";
    loginForm.style.transition = "background-color 0.5s ease";
    
    // 2. MANIPULACIÓN DEL DOM: Cambiar color del texto del formulario
    let labels = loginForm.querySelectorAll("label");
    labels.forEach(label => {
        label.style.color = "#8b0000"; // Rojo oscuro para contraste
        label.style.fontWeight = "bold";
    });
    
    // 3. MANIPULACIÓN DEL DOM: Cambiar estilo de los campos de entrada
    let inputs = loginForm.querySelectorAll("input");
    inputs.forEach(input => {
        input.style.borderColor = "#ff9999"; // Borde rojo claro
        input.style.backgroundColor = "#fffafa"; // Fondo blanco nieve
    });

    // Validar credenciales
    if (email === "admin@gmail.com" && password === "1234") {
        // 4. MANIPULACIÓN DEL DOM: Cambiar a verde para éxito
        loginForm.style.backgroundColor = "#e8ffe8"; // Verde pálido
        loginForm.style.border = "2px solid #28a745";
        
        labels.forEach(label => {
            label.style.color = "#155724"; // Verde oscuro
        });
        
        inputs.forEach(input => {
            input.style.borderColor = "#28a745";
            input.style.backgroundColor = "#ffffff";
        });

        // Mensaje de éxito
        mensaje.innerHTML = "✓ Inicio de sesión exitoso. Redirigiendo...";
        mensaje.style.color = "green";
        mensaje.style.fontWeight = "bold";
        mensaje.style.padding = "10px";
        
        // Redirigir a menú principal después de breve pausa
        setTimeout(function() {
            window.location.href = "menu.html";
        }, 1500);
    } else {
        // 5. MANIPULACIÓN DEL DOM: Cambiar a rojo más intenso para error
        loginForm.style.backgroundColor = "#ffebee"; // Rojo más pálido
        loginForm.style.border = "2px solid #dc3545";
        loginForm.style.boxShadow = "0 0 10px rgba(220, 53, 69, 0.2)";
        
        // Efecto de shake para indicar error
        loginForm.style.animation = "shake 0.5s";
        setTimeout(() => {
            loginForm.style.animation = "";
        }, 500);

        // Mensaje de error
        mensaje.innerHTML = "✗ Usuario o contraseña incorrectos. Intente nuevamente.";
        mensaje.style.color = "#dc3545";
        mensaje.style.backgroundColor = "#ffebee";
        mensaje.style.padding = "10px";
        mensaje.style.borderRadius = "5px";
        mensaje.style.marginTop = "10px";
        mensaje.style.border = "1px solid #f5c6cb";
        
        // Limpiar campo de contraseña
        document.getElementById("password").value = "";
        document.getElementById("password").focus();
        
        // 6. MANIPULACIÓN DEL DOM: Resaltar campos incorrectos
        document.getElementById("email").style.boxShadow = "0 0 0 0.2rem rgba(220, 53, 69, 0.25)";
        document.getElementById("password").style.boxShadow = "0 0 0 0.2rem rgba(220, 53, 69, 0.25)";
        
        // Restaurar estilos después de 2 segundos
        setTimeout(() => {
            document.getElementById("email").style.boxShadow = "";
            document.getElementById("password").style.boxShadow = "";
        }, 2000);
    }
}

// 7. MANIPULACIÓN DEL DOM: Agregar estilos CSS dinámicamente
function agregarEstilosDinamicos() {
    let style = document.createElement('style');
    style.innerHTML = `
        @keyframes shake {
            0% { transform: translateX(0); }
            25% { transform: translateX(-5px); }
            50% { transform: translateX(5px); }
            75% { transform: translateX(-5px); }
            100% { transform: translateX(0); }
        }
        
        .login-highlight {
            background-color: #ffeaea !important;
            transition: all 0.3s ease;
        }
    `;
    document.head.appendChild(style);
}

// Ejecutar al cargar la página
window.onload = function() {
    agregarEstilosDinamicos();
    
    // 8. MANIPULACIÓN DEL DOM: Añadir un título dinámico
    let header = document.querySelector('.header-login');
    if (header) {
        let subtitulo = document.createElement('div');
        subtitulo.className = 'subtitulo-dinamico';
        subtitulo.style.marginTop = '10px';
        subtitulo.style.fontStyle = 'italic';
        header.appendChild(subtitulo);
    }
};