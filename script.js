// --- script.js ---

document.addEventListener("DOMContentLoaded", function() {
    
    const auditForm = document.getElementById("auditForm");
    const successMessage = document.getElementById("successMessage");

    if(auditForm) {
        auditForm.addEventListener("submit", function(event) {
            event.preventDefault();

            const name = document.getElementById("name").value.trim();
            const email = document.getElementById("email").value.trim();
            const role = document.getElementById("role").value.trim();
            const companySize = document.getElementById("companySize").value;

            // Monta a mensagem para WhatsApp com todas as informações
            const phone = '552134425083'; // +55 21 3442-5083
            const lines = [];
            lines.push('Nova solicitação de Auditoria MexTI');
            lines.push('Nome: ' + (name || '-'));
            lines.push('E-mail: ' + (email || '-'));
            lines.push('Cargo: ' + (role || '-'));
            lines.push('Tamanho da empresa: ' + (companySize || '-'));
            lines.push('\nFonte: site - Lead Form');

            const text = encodeURIComponent(lines.join('\n'));
            const url = `https://wa.me/${phone}?text=${text}`;

            // Abre o WhatsApp Web / App em nova aba
            window.open(url, '_blank');

            // Mostra mensagem de sucesso localmente
            auditForm.style.display = "none";
            successMessage.style.display = "block";
        });
    }
});