

const loginForm      = document.getElementById("loginForm");
const loginBtn       = document.getElementById("loginBtn");
const usernameInput  = document.getElementById("username");
const passwordInput  = document.getElementById("password");
const messageBox     = document.getElementById("message");
const loginContainer = document.getElementById("loginContainer");
 


loginForm.addEventListener("submit", handleLoginClick);


passwordInput.addEventListener("keydown", function (event) {
  if (event.key === "Enter") {
    event.preventDefault(); 
    handleLoginClick(event);
  }
});


passwordInput.addEventListener("focus", function () {
  passwordInput.closest(".form-group").classList.add("is-focused");
  console.log("[FOCUS] password field focused");
});

passwordInput.addEventListener("blur", function () {
  passwordInput.closest(".form-group").classList.remove("is-focused");
  console.log("[BLUR] password field blurred");
});


function handleLoginClick(event) {
  event.preventDefault();

  const eventData = {
    username: usernameInput.value.trim(),
    password: passwordInput.value.trim(),
    timestamp: new Date().toLocaleTimeString(),
    valid: null 
  };

  raiseLoginAttempt(eventData);
}

function showMessage(text, type) {
  messageBox.textContent = text;
  messageBox.className = "message";
  if (type) messageBox.classList.add(type);
}


const loginAttemptHandlers = [];

function subscribeLoginHandler(handlerFn) {
  loginAttemptHandlers.push(handlerFn);
}

function raiseLoginAttempt(eventData) {
  console.log("Event: Login button clicked -> login attempt raised", eventData);
  loginAttemptHandlers.forEach(function (handler) {
    handler(eventData);
  });
}


function validateHandler(eventData) {
  
  if (eventData.username === "" || passwordInput.value.trim() === "") {
    eventData.valid = false;
    console.log("Handler 1 (Validate): missing username or password");
  } else {
    eventData.valid = true;
    console.log("Handler 1 (Validate): username and password present, continuing...");
  }
}

function auditHandler(eventData) {
  console.log(`Handler 2 (Audit): login attempt by "${eventData.username}" at ${eventData.timestamp}`);

  fetch("audit_logger.php", {
    method: "POST",
    headers: { "Content-Type": "application/x-www-form-urlencoded" },
    body: `username=${encodeURIComponent(eventData.username)}&timestamp=${encodeURIComponent(eventData.timestamp)}`
  }).catch(function () {
    
    console.log("Handler 2 (Audit): could not reach audit_logger.php");
  });
}


function displayHandler(eventData) {
  if (!eventData.valid) {
    console.log("Handler 3 (Display): showing validation error");
    NotificationCenter.publish("login:failed", {
      reason: "Please fill in both username and password."
    });
    return;
  }

  console.log("Handler 3 (Display): credentials present, verifying with server...");
  loginBtn.disabled = true;
  lockBackButton();
  NotificationCenter.publish("login:attempt", { username: eventData.username });
  runCredentialCheck(eventData.username, passwordInput.value);
}


let backLocked = false;

function lockBackButton() {
  if (backLocked) return;
  backLocked = true;
  history.pushState(null, "", location.href);
  window.addEventListener("popstate", absorbBack);
  console.log("[HISTORY] Back button locked while login is processing");
}

function unlockBackButton() {
  if (!backLocked) return;
  backLocked = false;
  window.removeEventListener("popstate", absorbBack);
  console.log("[HISTORY] Back button unlocked");
}

function absorbBack() {
  if (backLocked) {
    history.pushState(null, "", location.href);
  }
}


subscribeLoginHandler(validateHandler);
subscribeLoginHandler(auditHandler);
subscribeLoginHandler(displayHandler);

subscribeLoginHandler((eventData) => {
  console.log("Lambda: Login attempt detected!");
});



const NotificationCenter = (function () {
  const subscribers = {}; 

  function subscribe(eventName, callback) {
    if (!subscribers[eventName]) subscribers[eventName] = [];
    subscribers[eventName].push(callback);
  }

  function publish(eventName, data) {
    console.log(`[NOTIFICATION CENTER] ${eventName}`, data);
    if (!subscribers[eventName]) return;
    subscribers[eventName].forEach(function (callback) {
      callback(data);
    });
  }

  return { subscribe, publish };
})();

NotificationCenter.subscribe("login:attempt", function (data) {
  showMessage(`Attempting login for "${data.username}"...`, "info");
});


NotificationCenter.subscribe("login:success", function (data) {
  loginBtn.disabled = false;
  showMessage(`Welcome, ${data.username}! Redirecting...`, "success");
  setTimeout(function () {
   
    window.location.replace(roleHomePath(data.role));
  }, 1000);
});


function roleHomePath(role) {
  if (role === "Admin") return "admin/dashboard.php";
  if (role === "Manager") return "manager/dashboard.php";
  if (role === "Supplier") return "supplier/dashboard.php";
  return "login.php";
}


NotificationCenter.subscribe("login:failed", function (data) {
  loginBtn.disabled = false;
  unlockBackButton(); 
  showMessage(data.reason || "Login failed. Please try again.", "error");
});


async function checkCredentialsOnServer(username, password) {
  try {
    const response = await fetch("login_handler.php", {
      method: "POST",
      headers: { "Content-Type": "application/x-www-form-urlencoded" },
      body: `username=${encodeURIComponent(username)}&password=${encodeURIComponent(password)}`
    });

    const data = await response.json();

    if (data.status === "success") {
      NotificationCenter.publish("login:success", { username: data.username, role: data.role });
    } else {
      NotificationCenter.publish("login:failed", { reason: data.message });
    }
  } catch (err) {
    NotificationCenter.publish("login:failed", {
      reason: "Could not reach the server. Please try again."
    });
  }
}



function runCredentialCheck(username, password) {
  
  
  checkCredentialsOnServer(username, password);
}



loginBtn.addEventListener("click", function (event) {
  console.log("[TARGET] Login button clicked directly");
});

loginContainer.addEventListener(
  "click",
  function (event) {
    console.log("[CAPTURE] loginContainer detected click (tunneling down)");
  },
  true
);

loginContainer.addEventListener(
  "click",
  function (event) {
    console.log("[BUBBLE] loginContainer received the click (bubbled up)");
  },
  false
);

console.log("StockSentry login page loaded — script.js is connected.");
