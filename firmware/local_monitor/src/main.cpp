#include <Arduino.h>
#include <WiFi.h>
#include <WebServer.h>

namespace {
constexpr char AP_SSID[] = "LOCALDRONE-MONITOR";
constexpr uint32_t SERIAL_BAUD = 115200;
constexpr uint32_t STATUS_INTERVAL_MS = 1000;

WebServer server(80);
String apPassword;
uint32_t bootMs = 0;
uint32_t lastStatusMs = 0;
bool apStarted = false;

const char DASHBOARD[] PROGMEM = R"HTML(
<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width,initial-scale=1">
<meta name="theme-color" content="#101827">
<title>LOCALDRONE 1080 · Monitor</title>
<style>
:root{color-scheme:dark;--bg:#101827;--panel:#1b293b;--muted:#9aabc0;--line:#304158;--good:#42d392;--warn:#f4bd50}
*{box-sizing:border-box}body{margin:0;background:var(--bg);color:#f4f7fb;font:15px system-ui,-apple-system,Segoe UI,sans-serif}
main{max-width:760px;margin:auto;padding:20px}.top{display:flex;align-items:center;justify-content:space-between;gap:12px;margin-bottom:18px}
h1{font-size:20px;margin:0}.sub{color:var(--muted);font-size:13px;margin-top:4px}
.pill{border:1px solid var(--line);border-radius:999px;padding:6px 10px;font-size:12px}
.grid{display:grid;grid-template-columns:repeat(2,minmax(0,1fr));gap:12px}
.card{background:var(--panel);border:1px solid var(--line);border-radius:14px;padding:16px;min-width:0}
.label{font-size:12px;color:var(--muted)}.value{font-size:22px;font-weight:650;margin-top:8px;overflow-wrap:anywhere}
.wide{grid-column:1/-1}.banner{border:1px solid #876b32;background:#332b1a;color:#ffe0a0;border-radius:12px;padding:12px;margin:0 0 16px}
.camera{height:180px;display:grid;place-items:center;background:#0c1420;border:1px dashed var(--line);border-radius:10px;color:var(--muted);text-align:center;padding:16px}
.rows{display:grid;gap:10px;margin-top:12px}.row{display:flex;justify-content:space-between;gap:12px}.state{color:var(--good)}
footer{color:var(--muted);font-size:12px;margin:18px 2px}
@media(max-width:460px){main{padding:14px}.grid{gap:9px}.card{padding:13px}.value{font-size:19px}}
</style>
</head>
<body><main>
<header class="top"><div><h1>LOCALDRONE 1080</h1><div class="sub">Local Ground Station · Monitor only</div></div><span id="connection" class="pill">CONNECTING</span></header>
<p class="banner"><strong>MONITOR ONLY</strong> — RC is the primary flight-control link. This page has no flight or motor controls.</p>
<section class="grid">
 <article class="card"><div class="label">Wi-Fi access point</div><div id="apState" class="value">--</div><div id="apAddress" class="sub">--</div></article>
 <article class="card"><div class="label">Connected clients</div><div id="clients" class="value">--</div><div class="sub">Phone / laptop connections</div></article>
 <article class="card"><div class="label">Device uptime</div><div id="uptime" class="value">--</div><div class="sub">Since last boot</div></article>
 <article class="card"><div class="label">Telemetry</div><div id="telemetry" class="value">UNAVAILABLE</div><div class="sub">Flight controller not selected</div></article>
 <article class="card wide"><div class="label">Camera · OV2640</div><div class="camera">CAMERA DISABLED<br>Exact ESP32-S3 board and camera pin mapping are not confirmed.</div></article>
 <article class="card wide"><div class="label">System safety</div><div class="rows">
  <div class="row"><span>Web flight control</span><strong class="state">DISABLED</strong></div>
  <div class="row"><span>Motor / ESC outputs</span><strong class="state">NOT IMPLEMENTED</strong></div>
  <div class="row"><span>Flight controller telemetry</span><strong id="fcState">NOT CONFIGURED</strong></div>
 </div></article>
</section><footer>Refreshes local read-only status every 2 seconds. No Internet connection required.</footer>
</main>
<script>
const $=id=>document.getElementById(id);
function duration(ms){let s=Math.floor(ms/1000),h=Math.floor(s/3600),m=Math.floor((s%3600)/60),r=s%60;return h+'h '+m+'m '+r+'s'}
async function refresh(){try{const r=await fetch('/api/v1/status',{cache:'no-store'});if(!r.ok)throw Error('HTTP '+r.status);const d=await r.json();$('connection').textContent='CONNECTED';$('connection').style.color='var(--good)';$('apState').textContent=d.ap.active?'ACTIVE':'OFFLINE';$('apAddress').textContent=d.ap.address;$('clients').textContent=d.ap.clients;$('uptime').textContent=duration(d.uptime_ms);$('telemetry').textContent=d.telemetry.state.toUpperCase();$('fcState').textContent=d.telemetry.state==='receiving'?'RECEIVING':'NOT CONFIGURED'}catch(e){$('connection').textContent='DISCONNECTED';$('connection').style.color='var(--warn)'}}
refresh();setInterval(refresh,2000);
</script></body></html>
)HTML";

String makeRandomPassword() {
  static const char alphabet[] =
      "ABCDEFGHJKLMNPQRSTUVWXYZabcdefghijkmnopqrstuvwxyz23456789";
  String value;
  value.reserve(16);
  for (uint8_t i = 0; i < 16; ++i) {
    value += alphabet[esp_random() % (sizeof(alphabet) - 1)];
  }
  return value;
}

void sendJsonStatus() {
  const IPAddress ip = WiFi.softAPIP();
  String json;
  json.reserve(320);
  json += F("{\"schema\":\"localdrone.status.v1\",");
  json += F("\"device\":\"LOCALDRONE-1080\",");
  json += F("\"mode\":\"monitor_only\",");
  json += F("\"uptime_ms\":");
  json += String(millis() - bootMs);
  json += F(",\"ap\":{\"active\":");
  json += apStarted ? F("true") : F("false");
  json += F(",\"ssid\":\"");
  json += AP_SSID;
  json += F("\",\"address\":\"");
  json += ip.toString();
  json += F("\",\"clients\":");
  json += String(WiFi.softAPgetStationNum());
  json += F("},\"telemetry\":{\"state\":\"unavailable\",");
  json += F("\"age_ms\":null,\"source\":\"flight_controller_not_selected\"},");
  json += F("\"camera\":{\"state\":\"disabled\",\"model\":\"OV2640\"},");
  json += F("\"safety\":{\"web_control_enabled\":false,");
  json += F("\"motor_outputs_present\":false,\"rc_is_primary\":true}}");

  server.sendHeader("Cache-Control", "no-store");
  server.sendHeader("X-Content-Type-Options", "nosniff");
  server.send(200, "application/json; charset=utf-8", json);
}

void configureRoutes() {
  server.on("/", HTTP_GET, []() {
    server.sendHeader("Cache-Control", "no-store");
    server.send_P(200, "text/html; charset=utf-8", DASHBOARD);
  });
  server.on("/api/v1/status", HTTP_GET, sendJsonStatus);
  server.on("/health", HTTP_GET, []() {
    server.sendHeader("Cache-Control", "no-store");
    server.send(200, "text/plain; charset=utf-8", "ok");
  });
  server.onNotFound([]() {
    server.send(404, "text/plain; charset=utf-8", "Not found");
  });
  // Deliberately no POST, command, arming, motor, or flight-control routes.
  server.begin();
}

void startAccessPoint() {
  WiFi.mode(WIFI_AP);
  WiFi.setSleep(false);
  apPassword = makeRandomPassword();
  apStarted = WiFi.softAP(AP_SSID, apPassword.c_str());
  if (!apStarted) {
    Serial.println("[AP] ERROR: could not start access point");
    return;
  }
  configureRoutes();
  Serial.println("[AP] Started");
  Serial.printf("[AP] SSID: %s\n", AP_SSID);
  Serial.printf("[AP] Password (changes every boot): %s\n", apPassword.c_str());
  Serial.printf("[AP] URL: http://%s/\n", WiFi.softAPIP().toString().c_str());
}

}  // namespace

void setup() {
  Serial.begin(SERIAL_BAUD);
  delay(250);
  bootMs = millis();
  Serial.println();
  Serial.println("LOCALDRONE 1080 - LOCAL MONITOR");
  Serial.println("Mode: READ-ONLY. RC remains primary flight control.");
  Serial.println("No motor, ESC, arming, or flight-control functions exist.");
  startAccessPoint();
  if (!apStarted) {
    Serial.println("AP unavailable. Check board support and power.");
  }
}

void loop() {
  if (apStarted) server.handleClient();
  const uint32_t now = millis();
  if (now - lastStatusMs >= STATUS_INTERVAL_MS) {
    lastStatusMs = now;
    // Status is generated on request; no fabricated sensor data is stored.
  }
  delay(2);
}
