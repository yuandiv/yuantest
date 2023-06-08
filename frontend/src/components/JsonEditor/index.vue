<template>
    <div>
        <vue-json-pretty :editable="true" :show-line="true" :deep="4" editable-trigger="click" :data="data" />
    </div>
</template>
  
<script setup>
import VueJsonPretty from 'vue-json-pretty';
import 'vue-json-pretty/lib/styles.css';

const data = ref({
    "mode": 'jx',
    "input": {
        "dut": {
            "host": "",
            "username": "",
            "password": ""
        },
        "rule": {
            "update_mode": "",
            "rule_path": ""
        },
        "network": "",
        "speed": 5000
    },
    "output": {
        "dut": {
            "host": "",
            "username": "",
            "password": ""
        },
        "output_path": "",
        "backup_path": "",
        "resources": "",
        "compare": {
            "ignore_string_case": true,
            "ignore_order": true,
            "report_repetition": true
        }
    }
})
</script>