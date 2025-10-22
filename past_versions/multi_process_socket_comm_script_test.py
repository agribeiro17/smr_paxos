from multiprocessing import Process
import os
import socket

class Node:
  def __init__(self, timeout, listen_port, destination_port):
    self.to = timeout                 # Seconds
    self.ltn_port = listen_port
    self.dst_port = destination_port

class SpecificNode(Node):
  def __init__(self, timeout, listen_port, destination_port, name):
    super().__init__(timeout, listen_port, destination_port)
    print("Initialized Specific Node")
    self.name = name

  def __call__(self):
    print("Specific Node was called")
    while True:
      udp_server(self.ltn_port, self.to)
      pid = os.getpid()
      message = [f"Hello from Node {self.name} PID: {pid}"]
      udp_client(self.dst_port, message)

def udp_server(listen_port, timeout):
    """
    UDP server that listens for a message for a given timeout period.
    If no message is received in the given time, it times out.
    """
    server_socket = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
    server_socket.bind(('localhost', listen_port))  # Bind to all available interfaces on the given port

    # Set the timeout for the socket to the given number of seconds
    server_socket.settimeout(timeout)
    print(f"\nServer is listening on port {listen_port} for {timeout} seconds...")

    try:
        # Wait for a message (will timeout after `timeout`)
        data, addr = server_socket.recvfrom(1024)
        print(f"\nReceived message: '{data.decode()}' from {addr}")
    except socket.timeout:
        print(f"\nTimeout! No message received within {timeout} seconds.")
    finally:
        server_socket.close()

def udp_client(destination_port, messages):
    client_socket = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)

    for message in messages:
        client_socket.sendto(message.encode(), ('localhost', destination_port))
        print(f"\nClient sent: {message}")

    client_socket.close()

if __name__ == "__main__":

    node_1_instance = SpecificNode(2, 5002, 5003, "Osvaldo")
    node_2_instance = SpecificNode(3, 5003, 5002, "Roberto")

    node_1_process = Process(target=node_1_instance)
    node_2_process = Process(target=node_2_instance)

    node_1_process.start()
    node_2_process.start()

    print("Started Processes")

    node_1_process.join()
    node_2_process.join()

    print("Ended Processes")