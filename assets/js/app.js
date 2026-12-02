




function notify(message, icon) {
  if (typeof Swal !== "undefined") {
    Swal.fire({
      toast: true,
      position: "top-end",
      icon: icon || "success",
      title: message,
      showConfirmButton: false,
      timer: 2400,
      timerProgressBar: true
    });
  }
}


document.querySelectorAll("[data-swal-flash]").forEach(function (flash) {
  const message = (flash.textContent || "").trim();
  const icon = flash.dataset.swalFlash === "error" ? "error" : "success";
  flash.remove();
  if (message && typeof Swal !== "undefined") {
    Swal.fire({
      customClass: { popup: "ss-swal-popup" },
      title: icon === "success" ? "Saved successfully" : "Unable to complete action",
      text: message,
      icon: icon,
      confirmButtonText: "OK",
      confirmButtonColor: "#D9591E",
      allowOutsideClick: false,
      allowEscapeKey: false
    });
  }
});


document.querySelectorAll("form[data-confirm]").forEach(function (form) {
  form.addEventListener("submit", async function (event) {
    if (form.dataset.confirmed === "1") {
      delete form.dataset.confirmed;
      return;
    }
    if (typeof Swal === "undefined") return;
    event.preventDefault();
    event.stopImmediatePropagation();
    const submitter = event.submitter || form.querySelector('button[type="submit"], input[type="submit"]');
    const result = await Swal.fire({
      customClass: { popup: "ss-swal-popup" },
      title: form.dataset.confirm || "Confirm this change?",
      text: form.dataset.confirmText || "Please review before continuing.",
      icon: "question",
      showCancelButton: true,
      confirmButtonText: form.dataset.confirmButton || "Confirm",
      cancelButtonText: "Cancel",
      confirmButtonColor: "#D9591E",
      reverseButtons: true,
      allowOutsideClick: false,
      allowEscapeKey: false
    });
    if (!result.isConfirmed) return;
    form.dataset.confirmed = "1";
    if (typeof form.requestSubmit === "function") form.requestSubmit(submitter || undefined);
    else form.submit();
  }, true);
});



function openStockSentryForm(formId) {
  const form=document.getElementById(formId); if(!form)return;
  const overlay=form.closest('.ss-form-overlay'); if(!overlay)return;
  overlay.classList.add('is-open'); document.body.classList.add('ss-modal-open'); overlay.setAttribute('aria-hidden','false');
  const first=form.querySelector('input:not([type="hidden"]),select,textarea'); if(first)setTimeout(()=>first.focus(),40);
}
function closeStockSentryForm(formId) {
  const form=document.getElementById(formId); const overlay=form&&form.closest('.ss-form-overlay'); if(!overlay)return;
  overlay.classList.remove('is-open'); overlay.setAttribute('aria-hidden','true'); document.body.classList.remove('ss-modal-open');
}
(function setupLockedFormPopups(){
  const selectors=['form#addUserForm','form#addSupplierForm','form#addItemForm','form#editItemDetailsForm','form#createPoForm','form#cataloguePoForm','form.item-action-form','form#managerProfileForm','form#managerPasswordForm','form#supplierProfileForm','form#supplierPasswordForm','form#systemSettingsForm','form#backupScheduleForm','form#restoreForm'];
  document.querySelectorAll(selectors.join(',')).forEach(form=>{
    if(form.dataset.ssPopupReady==='1')return; form.dataset.ssPopupReady='1';
    const overlay=document.createElement('div'); overlay.className='ss-form-overlay'; overlay.setAttribute('aria-hidden','true');
    form.parentNode.insertBefore(overlay,form); overlay.appendChild(form); form.classList.remove('hidden'); form.classList.add('ss-form-popup');
    const defaults={addUserForm:'Invite User',addSupplierForm:'Add Supplier',addItemForm:'Add Inventory Item',editItemDetailsForm:'Edit Item Details',createPoForm:'Raise Purchase Order',cataloguePoForm:'Supplier Catalogue',managerProfileForm:'Edit Profile',managerPasswordForm:'Change Password',supplierProfileForm:'Edit Contact Details',supplierPasswordForm:'Change Password',systemSettingsForm:'System Settings',backupScheduleForm:'Automatic Backup Settings',restoreForm:'Restore Database'};
    const existingTitle=form.querySelector('h2');
    const title=existingTitle||document.createElement('h2');
    if(!existingTitle)title.textContent=defaults[form.id]||'Update Item Details';
    title.className='';
    const header=document.createElement('div'); header.className='ss-form-popup-header';
    const close=document.createElement('button'); close.type='button'; close.className='ss-form-popup-close'; close.setAttribute('aria-label','Close form'); close.textContent='×'; close.addEventListener('click',()=>closeStockSentryForm(form.id));
    header.append(title,close); form.insertBefore(header,form.firstChild);
  });
})();


async function postAction(endpoint, params) {
  const response = await fetch(endpoint, {
    method: "POST",
    headers: { "Content-Type": "application/x-www-form-urlencoded" },
    body: new URLSearchParams(params).toString()
  });
  return response.json();
}



function wireSearch(inputId, tableId) {
  const input = document.getElementById(inputId);
  if (!input) return;
  input.addEventListener("keyup", function () {
    const query = input.value.trim().toLowerCase();
    document.querySelectorAll(`#${tableId} tbody tr[data-search]`).forEach(function (row) {
      row.style.display = row.dataset.search.includes(query) ? "" : "none";
    });
  });
}

wireSearch("inventorySearch", "inventoryTable");
wireSearch("userSearch", "usersTable");



const alertTabs = document.querySelectorAll(".filter-tab[data-filter]");
alertTabs.forEach(function (tab) {
  tab.addEventListener("click", function () {
    alertTabs.forEach(function (t) { t.classList.remove("active"); });
    tab.classList.add("active");

    const filter = tab.dataset.filter;
    document.querySelectorAll("#alertsTable tbody tr[data-type]").forEach(function (row) {
      row.style.display = (filter === "all" || row.dataset.type === filter) ? "" : "none";
    });
  });
});



const logTabs = document.querySelectorAll("#logTabs .filter-tab[data-panel]");
logTabs.forEach(function (tab) {
  tab.addEventListener("click", function () {
    logTabs.forEach(function (t) { t.classList.remove("active"); });
    tab.classList.add("active");

    document.querySelectorAll(".log-panel").forEach(function (panel) {
      panel.classList.add("hidden");
    });
    document.getElementById(tab.dataset.panel).classList.remove("hidden");
  });
});



document.querySelectorAll(".item-action-form").forEach(function (form) {
  form.addEventListener("submit", async function (event) {
    event.preventDefault();

    const eventData = {
      itemId: form.dataset.itemId,
      action: form.dataset.action,
      value: form.querySelector('input[name="value"]').value,
      timestamp: new Date().toLocaleTimeString()
    };
    console.log("Event: item action submitted", eventData);

    if (eventData.action === "adjust_expiry" && window.Swal) {
      const confirmation = await Swal.fire({
        title: "Update expiry date?",
        text: eventData.value ? `Set the expiry date to ${eventData.value}?` : "Clear the expiry date for this item?",
        icon: "question",
        showCancelButton: true,
        confirmButtonText: "Save date",
        cancelButtonText: "Cancel",
        confirmButtonColor: "#D9591E"
      });
      if (!confirmation.isConfirmed) return;
    }

    try {
      const data = await postAction("item_actions.php", {
        item_id: eventData.itemId,
        action: eventData.action,
        value: eventData.value
      });

      if (data.status === "success") {
        if (data.column === "expiry_date") {
          document.getElementById("fieldExpiry").textContent = data.value || "Not set";
        } else {
          const target = data.column === "quantity" ? "fieldQuantity" : "fieldThreshold";
          document.getElementById(target).innerHTML = `<strong>${data.value} units</strong>`;
        }

        const logTable = document.querySelector("#activityLog tbody");
        const row = document.createElement("tr");
        row.innerHTML = `<td>${eventData.timestamp} — ${data.message}</td>`;
        logTable.prepend(row);

        closeStockSentryForm(form.id);
        notify(data.message, "success");
      } else {
        notify(data.message, "error");
      }
    } catch (err) {
      notify("Could not reach the server.", "error");
    }
  });
});



document.querySelectorAll(".delete-item-btn").forEach(function (btn) {
  btn.addEventListener("click", function () {
    const row = btn.closest("tr");
    const itemId = row.dataset.itemId;
    const itemName = row.dataset.itemName;

    if (typeof Swal === "undefined") return;

    Swal.fire({
      title: `Delete ${itemName}?`,
      text: "Its purchase orders and activity log will be removed too. This cannot be undone.",
      icon: "warning",
      showCancelButton: true,
      confirmButtonText: "Delete",
      confirmButtonColor: "#D9591E"
    }).then(async (result) => {
      if (!result.isConfirmed) return;
      const data = await postAction("item_actions.php", { action: "delete", item_id: itemId });
      if (data.status === "success") {
        row.remove();
        notify(data.message, "success");
      } else {
        notify(data.message, "error");
      }
    });
  });
});



const poTable = document.getElementById("poTable");
const poEndpoint = poTable ? poTable.dataset.poEndpoint : "po_actions.php";

function wirePoButton(selector, action, busyLabel) {
  document.querySelectorAll(selector).forEach(function (btn) {
    btn.addEventListener("click", async function () {
      const poId = btn.dataset.poId;
      console.log(`Event: PO #${poId} "${action}" clicked at ${new Date().toLocaleTimeString()}`);

      const original = btn.textContent;

      let extra = {};
      if (action === "receive" && typeof Swal !== "undefined") {
        const result = await Swal.fire({
          title: "Record received batch",
          html: '<p style="margin:0 0 12px;color:#666">Enter the batch / lot number from the delivered packaging. The supplier catalogue expiry date will be used automatically; you can edit it later in the item’s batch details.</p><input id="receiveBatchNumber" class="swal2-input" placeholder="Batch / lot number" required>',
          focusConfirm: false,
          showCancelButton: true,
          confirmButtonText: "Confirm Received",
          cancelButtonText: "Cancel",
          confirmButtonColor: "#D9591E",
          allowOutsideClick: false,
          allowEscapeKey: false,
          preConfirm: () => {
            const batch = document.getElementById("receiveBatchNumber").value.trim();
            if (!batch) { Swal.showValidationMessage("Batch / lot number is required."); return false; }
            return { batch_number: batch };
          }
        });
        if (!result.isConfirmed) return;
        extra = result.value;
      } else if (action === "approve" && typeof Swal !== "undefined") {
        const result = await Swal.fire({ title: "Approve and send this purchase order?", text: "The supplier will be notified that the order is ready for acknowledgement.", icon: "question", showCancelButton: true, confirmButtonText: "Approve & Send", cancelButtonText: "Cancel", confirmButtonColor: "#D9591E" });
        if (!result.isConfirmed) return;
      }

      btn.disabled = true;
      btn.textContent = busyLabel;

      try {
        const data = await postAction(poEndpoint, Object.assign({ action: action, po_id: poId }, extra));
        const row = document.querySelector(`tr[data-po-id="${poId}"]`);

        if (data.status === "success") {
          const cls = data.newStatus === "SENT" ? "tag-teal" : "tag-muted";
          row.querySelector(".po-status").innerHTML = `<span class="tag ${cls}">${data.newStatus}</span>`;

          
          if (data.newStatus === "SENT") {
            row.querySelector(".po-action").innerHTML =
              `<button class="btn-mini btn-mini-outline receive-po-btn" data-po-id="${poId}">Mark Received</button>`;
            wirePoButton(`.receive-po-btn[data-po-id="${poId}"]`, "receive", "Receiving...");
          } else {
            row.querySelector(".po-action").innerHTML = "";
          }
          notify(data.message, "success");
        } else {
          btn.disabled = false;
          btn.textContent = original;
          notify(data.message, "error");
        }
      } catch (err) {
        btn.disabled = false;
        btn.textContent = original;
        notify("Could not reach the server.", "error");
      }
    });
  });
}

wirePoButton(".approve-po-btn", "approve", "Approving...");
wirePoButton(".receive-po-btn", "receive", "Receiving...");



document.querySelectorAll(".edit-supplier-btn").forEach(function (btn) {
  btn.addEventListener("click", function () {
    const row = btn.closest("tr");
    if (typeof Swal === "undefined") return;

    Swal.fire({
      title: `Edit ${row.dataset.name}`,
      html:
        `<input id="supName" class="swal2-input" placeholder="Supplier name" value="${row.dataset.name}">
         <input id="supEmail" class="swal2-input" placeholder="Contact email" value="${row.dataset.email}">
         <input id="supPhone" class="swal2-input" placeholder="Contact phone" value="${row.dataset.phone}">`,
      confirmButtonText: "Save Changes",
      confirmButtonColor: "#D9591E",
      showCloseButton: true,
      allowOutsideClick: false,
      allowEscapeKey: false,
      focusConfirm: false,
      preConfirm: () => ({
        name: document.getElementById("supName").value.trim(),
        email: document.getElementById("supEmail").value.trim(),
        phone: document.getElementById("supPhone").value.trim()
      })
    }).then(async (result) => {
      if (!result.isConfirmed) return;

      const data = await postAction("supplier_actions.php", {
        action: "update",
        supplier_id: row.dataset.supplierId,
        name: result.value.name,
        email: result.value.email,
        phone: result.value.phone
      });

      if (data.status === "success") {
        row.dataset.name = data.name;
        row.dataset.email = data.email;
        row.dataset.phone = data.phone;
        row.querySelector(".sup-name").innerHTML = `<strong>${data.name}</strong>`;
        row.querySelector(".sup-email").textContent = data.email || "—";
        row.querySelector(".sup-phone").textContent = data.phone || "—";
        notify(data.message, "success");
      } else {
        notify(data.message, "error");
      }
    });
  });
});

document.querySelectorAll(".delete-supplier-btn").forEach(function (btn) {
  btn.addEventListener("click", function () {
    const row = btn.closest("tr");
    if (typeof Swal === "undefined") return;

    Swal.fire({
      title: `Delete ${row.dataset.name}?`,
      text: "This cannot be undone.",
      icon: "warning",
      showCancelButton: true,
      confirmButtonText: "Delete",
      confirmButtonColor: "#D9591E"
    }).then(async (result) => {
      if (!result.isConfirmed) return;
      const data = await postAction("supplier_actions.php", {
        action: "delete",
        supplier_id: row.dataset.supplierId
      });
      if (data.status === "success") {
        row.remove();
        notify(data.message, "success");
      } else {
        notify(data.message, "error");
      }
    });
  });
});



const exportBtn = document.getElementById("exportBtn");
if (exportBtn) {
  exportBtn.addEventListener("click", function () {
    notify("Backup download starting...", "info");
  });
}



const userActionHandlers = [];

function subscribeUserActionHandler(fn) {
  userActionHandlers.push(fn);
}

function raiseUserAction(eventData) {
  console.log("Event: user action confirmed -> raised", eventData);
  userActionHandlers.forEach(function (handler) {
    handler(eventData);
  });
}


function sendUserActionHandler(eventData) {
  console.log(`Handler 1 (Send): ${eventData.action} for user #${eventData.userId} at ${eventData.timestamp}`);

  postAction("user_actions.php", {
    action: eventData.action,
    user_id: eventData.userId,
    role: eventData.role || "",
    password: eventData.password || "",
    supplier_id: eventData.supplierId || "0"
  })
    .then((data) => eventData.onResult(data))
    .catch(() => eventData.onResult({ status: "error", message: "Could not reach the server." }));
}


function domUpdateHandler(eventData) {
  console.log("Handler 2 (DOM Update): queued — waiting on server response");
}


function auditUserActionHandler(eventData) {
  console.log(`Handler 3 (Audit): "${eventData.action}" requested on "${eventData.username}"`);
}

subscribeUserActionHandler(sendUserActionHandler);
subscribeUserActionHandler(domUpdateHandler);
subscribeUserActionHandler(auditUserActionHandler);
subscribeUserActionHandler((eventData) => {
  console.log("Lambda: User management action detected!");
});

function roleTagClass(role) {
  if (role === "Admin") return "tag-orange";
  if (role === "Manager") return "tag-teal";
  if (role === "Supplier") return "tag-orange";
  return "tag-muted";
}


document.querySelectorAll(".edit-user-btn").forEach(function (btn) {
  btn.addEventListener("click", function () {
    const row = btn.closest("tr");
    const currentRole = ["Admin", "Manager", "Supplier"].includes(row.dataset.role) ? row.dataset.role : "Manager";
    if (typeof Swal === "undefined") return;

    Swal.fire({
      customClass: { popup: "ss-swal-popup" },
      title: `Edit ${row.dataset.username}`,
      html:
        `<label class="ss-modal-label" for="swalRole">Account role</label>
         <select id="swalRole" class="swal2-select" style="display:block;width:100%;margin:0 auto 14px;">
           <option value="Admin"${currentRole === "Admin" ? " selected" : ""}>Admin</option>
           <option value="Manager"${currentRole === "Manager" ? " selected" : ""}>Manager</option>
           <option value="Supplier"${currentRole === "Supplier" ? " selected" : ""}>Supplier</option>
         </select>
         <label class="ss-modal-label" for="swalPassword">New password <span>(optional)</span></label>
         <input id="swalPassword" type="password" class="swal2-input" style="width:100%;margin:0 auto 14px;" placeholder="Leave blank to keep current password">
         <label class="ss-modal-label" for="swalSupplierId">Linked supplier</label>
         <select id="swalSupplierId" class="swal2-select" style="display:block;width:100%;margin:0 auto;">
           <option value="0">No supplier</option>${(window.stockSentrySuppliers || []).map(s => `<option value="${s.id}"${String(s.id) === String(row.dataset.supplierId) ? " selected" : ""}>${String(s.name).replace(/&/g, "&amp;").replace(/</g, "&lt;").replace(/>/g, "&gt;").replace(/\"/g, "&quot;").replace(/'/g, "&#39;")}</option>`).join("")}
         </select>`,
      confirmButtonText: "Save Changes",
      confirmButtonColor: "#D9591E",
      showCloseButton: true,
      allowOutsideClick: false,
      allowEscapeKey: false,
      focusConfirm: false,
      preConfirm: () => ({
        role: document.getElementById("swalRole").value,
        password: document.getElementById("swalPassword").value,
        supplierId: document.getElementById("swalSupplierId").value
      })
    }).then((result) => {
      if (!result.isConfirmed) return;

      raiseUserAction({
        action: "update",
        userId: row.dataset.userId,
        username: row.dataset.username,
        role: result.value.role,
        password: result.value.password,
        supplierId: result.value.supplierId || "0",
        timestamp: new Date().toLocaleTimeString(),
        onResult: (data) => {
          if (data.status === "success") {
            row.dataset.role = data.role;
            row.dataset.supplierId = data.supplierId || "0";
            row.querySelector(".user-role").innerHTML =
              `<span class="tag ${roleTagClass(data.role)}">${data.role}</span>`;
            notify(data.message, "success");

            // Admin changed their own role — their nav no longer matches
            // their permissions, so reload onto the right dashboard.
            if (data.reload) {
              setTimeout(() => window.location.replace("/EDP/login.php"), 1200);
            }
          } else {
            notify(data.message, "error");
          }
        }
      });
    });
  });
});

// ---- Delete ----
document.querySelectorAll(".delete-user-btn").forEach(function (btn) {
  btn.addEventListener("click", function () {
    const row = btn.closest("tr");
    if (typeof Swal === "undefined") return;

    Swal.fire({
      title: `Delete ${row.dataset.username}?`,
      text: "This cannot be undone.",
      icon: "warning",
      showCancelButton: true,
      confirmButtonText: "Delete",
      confirmButtonColor: "#D9591E"
    }).then((result) => {
      if (!result.isConfirmed) return;

      raiseUserAction({
        action: "delete",
        userId: row.dataset.userId,
        username: row.dataset.username,
        timestamp: new Date().toLocaleTimeString(),
        onResult: (data) => {
          if (data.status === "success") {
            row.remove();
            notify(data.message, "success");
          } else {
            notify(data.message, "error");
          }
        }
      });
    });
  });
});

/* ============================================================
   SUPPLIER — Purchase order acknowledgement / shipment
   ============================================================ */
function wireSupplierPoButton(btn) {
  if (!btn || btn.dataset.wired === "1") return;
  btn.dataset.wired = "1";
  btn.addEventListener("click", async function () {
    const row = btn.closest("tr");
    const poId = btn.dataset.poId;
    const action = btn.dataset.action;
    const original = btn.textContent;

    if (typeof Swal !== "undefined") {
      const result = await Swal.fire({
        title: action === "ship" ? "Mark this order as shipped?" : "Acknowledge this purchase order?",
        text: action === "ship"
          ? "This records that the physical goods have left your side."
          : "This confirms that your company has received and accepted the order details.",
        icon: "question",
        showCancelButton: true,
        confirmButtonText: action === "ship" ? "Yes, mark shipped" : "Acknowledge Order",
        cancelButtonText: "Cancel",
        confirmButtonColor: "#D9591E"
      });
      if (!result.isConfirmed) return;
    }

    btn.disabled = true; btn.textContent = action === "ship" ? "Updating..." : "Acknowledging...";
    try {
      const data = await postAction("po_actions.php", { action, po_id: poId });
      if (data.status === "success") {
        if (row) {
          row.querySelector(".po-status").innerHTML = `<span class="tag ${data.newStatus === "SHIPPED" ? "tag-orange" : "tag-teal"}">${data.newStatus}</span>`;
          const actionCell = row.querySelector(".supplier-po-current-action");
          if (actionCell) {
            if (data.newStatus === "ACKNOWLEDGED") {
              actionCell.innerHTML = `<button class="btn-mini btn-mini-outline supplier-po-btn" data-po-id="${poId}" data-action="ship">Mark Shipped</button>`;
              wireSupplierPoButton(actionCell.querySelector(".supplier-po-btn"));
            } else { actionCell.textContent = "Awaiting receipt"; }
          }
        }
        notify(data.message, "success");
      } else { btn.disabled=false; btn.textContent=original; notify(data.message,"error"); }
    } catch(e) { btn.disabled=false; btn.textContent=original; notify("Could not reach the server.","error"); }
  });
}
document.querySelectorAll(".supplier-po-btn").forEach(wireSupplierPoButton);
