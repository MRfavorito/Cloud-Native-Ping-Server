import sys
import urllib.request
import urllib.error

def test_ping(ip):
    url = f"http://{ip}:8080"
    try:
        with urllib.request.urlopen(url, timeout=10) as response:
            status_code = response.getcode()
            body = response.read().decode('utf-8')
            if status_code == 200:
                print(f"Success! Server at {url} returned: {body}")
            else:
                print(f"Failed! Server at {url} returned status code: {status_code}")
    except urllib.error.URLError as e:
        print(f"Error connecting to {url}: {e}")
    except Exception as e:
        print(f"An unexpected error occurred: {e}")

if __name__ == "__main__":
    if len(sys.argv) != 2:
        print("Usage: python test_api.py <IP_ADDRESS>")
        sys.exit(1)
    
    ip_address = sys.argv[1]
    test_ping(ip_address)
