const WebSocket = require('ws');
const wss = new WebSocket.Server({ port: process.env.PORT || 8080 });
let rooms = {};
console.log("Server Running...");
wss.on('connection', (ws) => {
  ws.on('message', (msg) => {
    let data;
    try { data = JSON.parse(msg.toString()); } catch(e) { return; }
    if (data.type === "join") {
      ws.room = data.code;
      if (!rooms[data.code]) rooms[data.code] = [];
      rooms[data.code].push(ws);
    }
    if (["tap","back","home","recent","open_dialer","open_sms","open_contacts","open_gallery","open_files","open_camera","list_apps","open_youtube","open_whatsapp","toggle_wifi","toggle_data","toggle_flash","volume_up","volume_down","brightness_up","brightness_down","get_location","get_battery","get_network","start_audio","stop_audio","start_video","stop_video","audio_data","screen","host_info","location","ping"].includes(data.type)) {
      let clients = rooms[ws.room] || [];
      clients.forEach(c => { if (c !== ws && c.readyState === 1) c.send(JSON.stringify(data)); });
    }
    if (data.type === "ping") ws.send(JSON.stringify({type:"pong"}));
  });
  ws.on('close', () => {
    if (ws.room && rooms[ws.room]) rooms[ws.room] = rooms[ws.room].filter(c => c !== ws);
  });
});
