<template>
    <y-dialog @open="open" @close='emit("close")' width="1000px" append-to-body>
        <div class="lycontainer">
            <terminal-ssh :wsuri="wsuri"></terminal-ssh>
        </div>
    </y-dialog>
</template>

<script setup name="NewTerminal">
import TerminalSsh from "@/components/TerminalSSH";
const emit = defineEmits(['close'])
console.log(import.meta.env)
const wsuri = ref(import.meta.env.VITE_APP_BASE_API + "/oms/device/webssh/")

function openTerminal() {
    let url = window.location.href
    let getqyinfo = url.split('?')[1]
    let getqys = new URLSearchParams('?' + getqyinfo)
    let id = getqys.get('id')
    let host = getqys.get('host')
    document.title = host + "在线终端WEBSSH"
    // this.wsuri = this.wsuri + "?id=" + id
}
// openTerminal()
</script>
<style lang="scss" scoped>
.lycontainer {
    background: black;
    height: 100%;
    width: 100%;
    /*background: black;*/
    /*padding: 10px;*/
    overflow: hidden;
}
</style>