import subprocess

cmd = ["qemu-system-avr", "-M", "mega2560", "-display", "none",
       "-monitor", "none", "-serial", "stdio", "-bios", "build/firmware.elf"]
with subprocess.Popen(cmd, stdout=subprocess.PIPE) as proc:
    try:
        data, _ = proc.communicate(timeout=6)
    except subprocess.TimeoutExpired:
        proc.kill()
        data, _ = proc.communicate()
    else:
        raise SystemExit("QEMU stopped unexpectedly")
print("UART:", data[:20].decode(errors="replace"))
if not data.startswith(b"1010"):
    raise SystemExit("Expected alternating LED states")
print("PASS: simulated LED states")
