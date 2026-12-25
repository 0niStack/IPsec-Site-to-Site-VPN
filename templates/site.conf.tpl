connections {
  site2site {
    version = 2
    local_addrs  = ${LOCAL_IP}
    remote_addrs = ${REMOTE_IP}
    proposals = aes256gcm16-sha384-ecp384
    dpd_delay = 30s
    local  { auth = psk; id = ${LOCAL_IP} }
    remote { auth = psk; id = ${REMOTE_IP} }
    children {
      lan {
        local_ts  = ${LOCAL_TS}
        remote_ts = ${REMOTE_TS}
        esp_proposals = aes256gcm16-ecp384
        start_action = start
        dpd_action = restart
      }
    }
  }
}
secrets {
  ike-site2site { id = ${REMOTE_IP}; secret = "${PSK}" }
}
