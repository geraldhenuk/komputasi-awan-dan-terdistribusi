"""
Tugas 10 - Load Test Sederhana

Mengirim banyak request konkuren ke Load Balancer (http://localhost:8080)
dan menghitung berapa kali masing-masing instance app menangani request,
untuk membuktikan distribusi beban.
"""

import urllib.request
import threading
import time
from collections import Counter

TARGET_URL = "http://localhost:8080/"
TOTAL_REQUESTS = 300
CONCURRENCY = 30

hasil = Counter()
latensi_list = []
lock = threading.Lock()
semaphore = threading.Semaphore(CONCURRENCY)


def kirim_request():
    mulai_req = time.perf_counter()
    try:
        with urllib.request.urlopen(TARGET_URL, timeout=5) as resp:
            body = resp.read().decode("utf-8").strip()
            # Ambil nama instance dari format "Ditangani oleh instance: app1"
            instance_id = body.split(":")[-1].strip()
            latensi_ms = (time.perf_counter() - mulai_req) * 1000
            with lock:
                hasil[instance_id] += 1
                latensi_list.append(latensi_ms)
    except Exception:
        with lock:
            hasil["ERROR"] += 1
    finally:
        semaphore.release()


def main():
    print(f"Mengirim {TOTAL_REQUESTS} request dengan concurrency {CONCURRENCY} ...")
    start = time.time()

    threads = []
    for _ in range(TOTAL_REQUESTS):
        semaphore.acquire()
        t = threading.Thread(target=kirim_request)
        threads.append(t)
        t.start()

    for t in threads:
        t.join()

    durasi = time.time() - start
    avg_latensi = sum(latensi_list) / len(latensi_list) if latensi_list else 0
    max_latensi = max(latensi_list) if latensi_list else 0

    print(f"\nSelesai dalam {durasi:.2f} detik")
    print(f"Latensi rata-rata : {avg_latensi:.2f} ms (maks: {max_latensi:.2f} ms)")
    print("Distribusi beban per instance:")
    for instance_id, jumlah in hasil.most_common():
        print(f"  {instance_id}: {jumlah} request")


if __name__ == "__main__":
    main()