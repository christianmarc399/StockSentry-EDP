
document.querySelectorAll("a[data-confirm-logout]").forEach(function (link) {
  link.addEventListener("click", async function (event) {
    event.preventDefault();
    if (typeof Swal === "undefined") return;
    const result = await Swal.fire({
      title: "Log out of StockSentry?",
      text: "You will be returned to the login page.",
      icon: "question",
      showCancelButton: true,
      confirmButtonText: "Yes, log out",
      cancelButtonText: "Stay signed in",
      confirmButtonColor: "#D9591E",
      reverseButtons: true,
      customClass: {
        confirmButton: "ss-logout-confirm",
        cancelButton: "ss-logout-cancel"
      },
      didOpen: function () {
        if (!document.getElementById("ss-logout-hover-styles")) {
          const style = document.createElement("style");
          style.id = "ss-logout-hover-styles";
          style.textContent = `
            .swal2-popup .ss-logout-confirm,
            .swal2-popup .ss-logout-cancel {
              transition: background-color .18s ease, box-shadow .18s ease, transform .18s ease;
            }
            .swal2-popup .ss-logout-confirm:hover {
              background-color: #B94716 !important;
              box-shadow: 0 4px 10px rgba(185, 71, 22, .25);
              transform: translateY(-1px);
            }
            .swal2-popup .ss-logout-cancel:hover {
              background-color: #E9E5E1 !important;
              box-shadow: 0 3px 8px rgba(35, 29, 24, .12);
              transform: translateY(-1px);
            }
            .swal2-popup .ss-logout-confirm:active,
            .swal2-popup .ss-logout-cancel:active {
              transform: translateY(0);
            }
          `;
          document.head.appendChild(style);
        }
      },
      allowOutsideClick: false,
      allowEscapeKey: false
    });
    if (result.isConfirmed) window.location.href = link.href;
  });
});
