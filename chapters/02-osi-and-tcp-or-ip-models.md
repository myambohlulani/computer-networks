---
header-includes:
  - \usepackage{float}
  - \floatplacement{figure}{H}
---

# OSI and TCP/IP Models

## Why do we need network models?

---

- *Suppose you have a computer running Arch Linux and you want to send a file to another computer running Windows. They run different operating systems and may have different network hardware, applications and communication technologies, yet they can still communicate.*

- **How?** They follow agreed networking standards and protocols.
- Network models help us organise communication responsibilities into manageable layers.
- Think of a network model as a blueprint that explains how data travels from one device to another.

### The two most important models

1. **OSI model** - a **conceptual model** with 7 layers.
2. **TCP/IP model** - a **practical model**, commonly described in 4 layers.

## OSI Model

---

- *OSI* stands for **Open Systems Interconnection**
- It is a conceptual framework developed to standardise how different systems communicate over a network.
- The OSI model divides network communication into 7 layers.

  ![The seven layers of the OSI model](../assets/OSI-pyramid-2d.png){#fig:osi width=50%}

- Layer 7 being on top and layer 1 at the bottom of the pyramid on [Figure 1.1](#fig:osi).
- Each layer has a specific responsibility and together, the layers describe the communication process.

### Layer 1: Physical Layer

---

- This is the *lowest layer* of the OSI model.
- The main responsibility of the physical layer is to transmit raw bits(0 and 1) between devices through a physical transimission medium.
- **What are bits?** computer represents information using binary digits $\{0, 1\}$, 0 or 1 is called a bit and together bits.
- When your computer sends data over an Ethernet cable, the Physical Layer handles the transmission of the corresponding signals.

#### What does Physical layer deal with?
- It deals with physical characteristics of communication.
- The physical characteristics include: *Cables(Ethernet and fibre-optic), Connectors, Electrical Signals, Radio Signals, Light Signals, Data transmission rates at the physical level.*

#### Which Devices operates at Physical layer?
**3 useful categories**:

1. **Network devices**
    - Hubs
    - Repeater

2. **Transmission Media**
    - Ethernet cables
    - Fibre-optic cables

3. **Components**
    - Connectors
    - Transceivers

- A traditional repeater operates at layer 1 because it regenerates signals without examining MAC or IP addresses.

### Layer 2: Data Link Layer
- This layer is responsible for transferring data between devices on the **same local network**.
- This layer organises the raw bits transmitted from layer 1 into units called **frames**.

#### Frame
- A frame *is a formatted unit of data created at the Data Link Layer, containing a payload, addressing information and control information needed to transfer data across a local network link*.
- When the data is sent via the Ethernet, Layer 2 packages that data into Ethernet frame.
- When the data is sent via the WI-FI(**IEEE 802.11**), Layer 2 packages the data into 802.11 frame.
- When the data is sent via PPP(point to point protocol), Layer 2 will package it into PPP frame.
- So basically the packaging depends on the technology that has been used.

**An Ethernet frame typically contains:**

- Source MAC address - where the frame came from.

- Destination MAC address - where the frame should go.

- Payload - the data being carried.

- Error-checking information (FCS). The Frame Check Sequence (FCS) is used for error detection. The receiver checks it to determine whether the Ethernet frame was corrupted during transmission. It uses a calculation called Cyclic Redundancy Check (CRC). FCS helps detect errors. It does not correct errors. If corruption is detected, the frame is typically discarded.

![Ethernet Frame II](../assets/ethernet-frame.png){#fig:ethernet2 width=70%}

#### MAC Address
- MAC stands for **Media Access Control**.
- A MAC Address is a hardware-level address associated with a network interface.
- It is used to identify network interfaces on a local network.
- Example of a MAC Address, `A0:B1:C2:D3:E4:F5`

**Network devices Associated with layer 2:**

1. Switches

2. Bridges

- **REMEMBER**: A switch examine the MAC addresses to decide where to forward Ethernet Frames.
- **NOTICE**: A switch does not normally use IP addresses to forward ordinary Ethernet frames. It uses MAC addresses.

### Layer 3: Network Layer
- This layer is responsible for moving packets between different networks.
- This is where IP Addressing and Routing becomes important.
- **IP** stands for *Internet Protocol*
- **Internet Protocol Address** is a logical address assigned to a network interface.
- Example of IP Address: *192.168.1.0*
- **NOTE:** Unlike a MAC address, which identifies a network interface at Layer 2, an IP address is used for logical addressing across networks.

#### Packets
- is a small unit of data sent across a network.
- Large messages are split into packets, which travel independently and are reassembled at the destination.
- Each packet has

    1. a **header** with control information, such as the source and destination IP addresses.

    2. a **payload**, which is the piece of data being carried.

    3. Other control information, such as the TTL field in IPv4

- a small unit of data is a packet(more precisely, IP packets).


**Routing** is the process of determining how packets travel from their source network towards their destination network.

Routers operates at layer 3 because they examine destination IP addresses and consult routing tables to determine where to forward packets.

*Suppose an Arch computer has an ip address 192.196.0.1 and a server on 8.8.8.8, The Arch computer sends traffic to its default gateway, and the router uses its routing table to determine the next hop.*

**NOTE**: A router does not simply replace MAC addresses with IP addresses. Both addressing systems can be present as a packet travels inside a frame

### Layer 4: Transport Layer
- This layer is responsible for end-to-end data delivery between applications running on different devices.
- Its responsibilities include: Application-to-application delivery, Port addressing, Segmentation, Reliability and ordering with TCP, Multiplexing and demultiplexing data between applications.
- The transport layer takes application data and divides it into manageable units.
- TCP calls its data *Segments*.
- UDP calls its data *Datagrams*.
- A computer uses a *port number* to determine which application should receive incoming data.

**Example of Ports:**

|Port|Common Service|
|----|--------------|
|80| HTTP|
|443| HTTPS|
|22|SSH|
|53|DNS|

- An IP address helps identify the destination device/interface, while a port number helps identify the destination application or service.
- The 2 major transport protocols are **TCP** and **UDP**.
- **TCP** stands for *Transmission Control Protocol*.
- TCP is connection-oriented, provides reliable ordered delivery, Uses acknowledgements and retransmissions.
- **UDP** stands for *User Datagram Protocol*.
- UDP is connectionless, does not guarantee delivery or ordering and has less protocol overhead than TCP.
- **Analogy**: Breaking a long letter into numbered pages, ensuring all pages arrive, and requesting missing ones.

### Layer 5: Session Layer

---

- This layer is responsible for establishing, managing and terminating communication sessions between applications.
- A **session** is an ongoing communication interaction between two systems or applications.

    *Suppose two computers participating in a remote communication session. The session layer conceptually handles a session establishment(starts a communication session), session management(maintains and coordinates the session) and lastly session termination.*
- Another important responsibility is a **dialog control**
- The Session Layer also describes how communication between two systems is coordinated.

    *Example: It can manage whether communication happens in one direction or in both directions simultaneously.*
- This layer can also provide synchronisation points during data exchange.

    *Suppose you are transferring a very large file. If communication is interrupted, synchronisation points can help systems resume from an appropriate checkpoint rather than starting the entire operation again.*

#### How does Synchronisation points work?
- The Session Layer inserts major and minor synchronisation points.
- Major synchronisation points confirm that all data up to that point has been successfully received and processed. They usually require acknowledgment.
- Minor synchronisation points are lighter checkpoints that allow resynchronisation without full confirmation of every previous major point.
- If a failure occurs, one side can request resynchronisation back to a known good point.
- The other side rewinds its state to that point and continues from there.

**NOTE:** The OSI model is conceptual. Modern TCP/IP networking does not always implement a separate Session Layer. Its responsibilities are often handled by application protocols and libraries.

### Layer 6: Presentation Layer
- This layer is responsible for ensuring that data is represented in a format the receiving application can understand.
- This layer can be thought of as a layer that is concerned with how information is represented.
- This layer has 3 important responsibilities:

    1. Data translation and formatting

        1.1 Different systems may represent data differently so this layer handles converting data into appropriate format.

        *i.e Ascii, Unicode (UTF-8), Different data representations*
    2. Encryption and Decryption

        2.1 Encryption transforms readable information into an encoded form to protect it.

        2.2 Decryption reverses that process.

        *i.e Data may be encrypted before transmission and decrypted by the receiving system.*

    3. Compression and Decompression

        3.1 Compression reduces the amount of data that needs to be transmitted.

        3.2 Decompression restores the original data.

        *i.e compressing an image, compressing a file before sending*

- **REMEMBER:** These are conceptual OSI responsibilities. In real TCP/IP systems, encryption, formatting and compression may be implemented by application protocols and libraries.

### Layer 7: Application Layer
- This is the highest layer of the OSI model.
- This layer provides network services and interfaces that applications use to communicate over a network.
- This layer allows applications to access network services such as:

    Web browsing.

    Email communication.

    File transfers.

    Domain name resolution.

    Remote access.

#### Common Application Layer protocol
1. HTTP(**H**ypertext **T**ransfer **P**rotocol): Transfers web content
2. HTTPS(**H**ypertext **T**ransfer **P**rotocol **S**ecure): Secure web communication
3. FTP(**F**ile **T**ransfer **P**rotocol): File transfer
4. SMTP(**S**imple **M**ail **T**ransfer **P**rotocol): Sending email
5. DNS(**D**omain **N**ame **S**ystem): Resolves domain names to IP addresses
6. SSH(**S**ecure **Sh**ell): Secure remote access
7. POP3(**P**ost **O**ffice **P**rotocol version 3)/IMAP(**I**nternet **M**essage **A**ccess **P**rotocol): retrieves email
8. DHCP(**D**ynamic **H**ost **C**onfiguration **P**rotocol): assigns IP addresses automatically

#### Practical example
*Suppose you open Firefox and visit: **https://www.google.com**, Several things happen. First your browser uses DNS to find the server's IP Address, secondly it uses HTTPS to communicate securely with the website and lastly the data travels trough the lower OSI layer.*

**REMEMBER** The OSI model describes seven layers, but not every real-world networking implementation has seven separate software components. i.e TCP/IP combines some of the OSI layers.

![OSI layers summary](../assets/osi-layers.png){#fig:osi-summary width=75%}

### Data Encapsulation
- Data Encapsulation is the process of wrapping data with protocol information (headers and sometimes trailers) as it travels down the layers of the OSI or TCP/IP model on the sending device.
- Each layer adds its own control information so the corresponding layer on the receiving device knows how to handle the data.
- Data Encapsulation occurs on the sending device.

![Data Encapsulation](../assets/data-encapsulation.png){#fig:data-enc width=70%}

#### Practical Example
- *Suppose you want to send a message from your computer to another computer, data starts from layer 7 going downwards, The application layer will create the original data, The transport layer will add a **Transport header**(source & destination port numbers, sequence numbers, checksum, etc.), The unit is now called a Segment (TCP) or Datagram (UDP). The Network Layer will add a Network header (source & destination IP addresses, TTL, protocol type, etc.). and now the unit is called packet. Data Link Layer dds MAC addressing and frame information and now the unit is called Frame and Lastly Physical Layer transmits the bits as physical signals and now the units are called bits.*

- so basically each layer adds its own information the way it is showed in [Figure 1.4](#fig:data-enc).
- Transport Layer adds port information, Network Layer adds IP addresses and Data Link Layer adds MAC addresses...etc

### Data Decapsulation
- This process occurs on the receiving computer.
- The receiving computer moves from the lowest layer(Physical layer) to the top layer(Application layer).

#### The receiving device:
1. Receives the physical signals and reconstructs bits.
2. Processes the Data Link frame and removes its Layer 2 information.
3. Processes the IP packet and removes its Layer 3 information.
4. Processes the TCP segment or UDP datagram.
5. Delivers the original application data to the appropriate application.

![Data Decapsulation](../assets/data-decapsulation.png){#fig:data-dec width=70%}

###  PDU
- PDU stands for Protocol Data Unit.
- This is one of the most important networking term.
- A **PDU** is the name given to a unit of data as it is handled at a particular network layer.
- Different OSI layers use different names for their data.

|OSI Layer|PDU|
|---------|---|
|Application Layer | Data |
|Presentation Layer | Data |
|Session Layer | Data |
|Transport Layer | Datagram(UDP) or Segment(TCP)|
|Network Layer | Packet|
|Data Link Layer | Frame|
|Physical Layer| Bits|

## TCP/IP Model
- TCP/IP model describes how devices communicate over real-world networks including the internet.
- Unlike OSI Model, This model consists of 4 layers that are commonly taught(5 in Total).

![4 layers](../assets/tcp_ip_four_layer_pyramid.png){#fig-tcp-layers-4 width=50%}
![5 layers](../assets/tcp_ip_five_layer_pyramid.png){#fig-tcp-5 width=50%}

#### How does TCP/IP model relates to OSI model?
- Application Layer in TCP/IP model is equivalent to Application, Presentation and Session layers in OSI model.
- Transport	Layer in TCP/IP model is equivalent to Transport Layer in OSI model.
- Internet in TCP/model is equivalent to Network Layer in OSI Model.
- Network Access Layer(Link Layer) in TCP/IP Model is equivalent to Data Link layer and Physical Layer in OSI model.

**REMEMBER:** TCP/IP is a practical networking model based on the protocols used for communication across networks.

#### Practical Example
- Imagine you open Firefox on your computer and visit https://www.google.com.

**Different layers have different responsibilities:**

- Application Layer: HTTPS handles web communication.
- Transport Layer: TCP provides reliable data delivery.
- Internet Layer: IP handles addressing and routing.
- Network Access Layer(Link Layer): Ethernet or Wi-Fi handles communication over the local link.

## Exercises
1. What is the main purpose of a network model?
2. In Computer Networks, What does the abbreviation OSI stand for?
3. How many layers does the OSI model have?
4. Which OSI layer is responsible for routing packets between different networks?
5. A computer sends data to another computer through an Ethernet cable.

    5.1 Which OSI layer handles the transmission of raw bits?

    5.2 What are the two binary digits used to represent data?

    5.3 Name one network device that traditionally operates at the layer mentioned in 5.1.
6. Which statement best describes the Physical Layer? Explain.

    A. It handles IP addresses and routing.

    B. It transmits raw bits through a communication medium.

    C. It handles MAC addresses and Ethernet frames.

7. Which IEEE standard is Wi-Fi based on?
8. What does the abbreviation MAC stand for in Computer Network?
9. What is the purpose of the MAC address?
10. A computer sends an Ethernet frame to another computer on the same LAN.

    10.1 Which OSI layer is responsible for handling this frame?

    10.2 Which type of address does a switch examine when forwarding the frame?

    10.3 Name one other network device, besides a switch, that traditionally operates at this layer.
11. A computer sends data to a server located on a different network.

    11.1. Which OSI layer is responsible for routing packets between networks?

    11.2. Which type of address does a router examine to make forwarding decisions?

    11.3. What is the name of the table a router consults to determine where to forward packets?
12. Your computer is running a web browser and an SSH client simultaneously. Both receive network data.

    12.1. Which OSI layer uses port numbers to direct data to the appropriate application?

    12.2. Which Transport Layer protocol provides reliable, ordered delivery?

    12.3. Which protocol uses datagrams and does not guarantee delivery?

    12.4 Which port does the HTTPS and SSH commonly use?
13. Two applications need to establish and maintain a communication session.

    13.1. Which OSI layer is responsible for managing communication sessions?

    13.2. Name one operation performed by this layer.

    13.3. What is the purpose of synchronisation points?
14. A computer prepares information for transmission.

    14.1. Which OSI layer handles data translation and formatting?

    14.2. What process transforms readable information into an encoded form to protect it?

    14.3. What process reduces the amount of data that needs to be transmitted?
15. You open Firefox on Arch Linux and visit a website using HTTPS.

    15.1. Which OSI layer provides the network services used by applications?

    15.2. Which protocol provides secure web communication?

    15.3. Which protocol translates domain names into IP addresses?
16. Which OSI layer handles IP addressing and routing?
17. Which OSI layer handles MAC addressing and frames?
18. A computer is sending data over a network.

    18.1. What is the process of adding headers and trailers as data moves down the network layers called?

    18.2. What is the reverse process at the receiving device called?

    18.3. Which OSI layer adds the source and destination IP addresses?
19. Identify the correct PDU for each layer:

    1. Transport Layer using TCP.

    2. Network Layer.

    3. Data Link Layer.

    4. Physical Layer.
20. Which TCP/IP layer is responsible for:

    20.1. Routing packets between different networks?

    20.2. Delivering data to the correct application using port numbers?
21. Which three OSI layers are grouped into the TCP/IP Application Layer?
22. Which TCP/IP layer corresponds to the OSI Data Link and Physical layers?
23. How many layers does each model have?

    23.1. OSI model.

    23.2. TCP/IP model.
24.

    24.1 Which TCP/IP layer is responsible for IP addressing and routing?

    24.2. Which TCP/IP layer is responsible for port numbers?

    24.3. Which TCP/IP layer handles the transmission of frames over the local network?
25. What is the primary purpose of the OSI model in computer networking?
26. Which OSI layer is responsible for logical addressing and routing packets between different networks?
27. Explain the main responsibility of the Physical Layer.
28. A switch receives an Ethernet frame and examines its destination MAC address to decide where to forward it. Which OSI layer is involved, and why?
29. What is the difference between the Session Layer and the Presentation Layer?
30. Which OSI layer is responsible for end-to-end communication and uses port numbers to identify applications?
31. Explain one major difference between TCP and UDP.
32. Name two protocols associated with the OSI Application Layer.
33. What is the purpose of an IP address when communicating across different networks?
34. Why does a receiving device need to check the Frame Check Sequence (FCS) in an Ethernet frame?
35. Define data encapsulation.
36. What is data decapsulation, and in which direction does it happen?
37. Identify the PDU used by:
    1. Transport Layer using TCP.
    2. Network Layer.
38. What is the difference between a frame and a packet?
39. During encapsulation, which OSI layer adds source and destination MAC addresses?
40. How many layers does the TCP/IP model have, and name them.
41. Which three OSI layers are combined into the TCP/IP Application Layer?
42. Which TCP/IP layer is responsible for IP addressing and routing?
43. Explain one difference between the OSI model and the TCP/IP model.
44. A computer sends data to a server on another network. Describe how the TCP/IP layers participate in delivering that data, from the Application Layer down to the Network Access Layer. Explain the responsibility of each of the four layers in the process.

## Solutions
1. Explains and organises how data travels between devices.
2. Open Systems Interconnection
3. 7 layers
4. Network layer (Layer 3)
5.
    5.1 Physical layer(Layer 1)

    5.2 0 and 1

    5.3 Repeater
6. **B**, The physical layer transmits raw bits between devices through a physical transmission medium such as Ethernet cables, fibre-optic cables or wireless radio signals.
7. IEEE 802.11
8. Media Access Control
9. It is used to identify network interfaces on a local network.
10.
    10.1 Data Link Layer (Layer 2)

    10.2 MAC Address

    10.3 Bridges
11.
    11.1 Network Layer (Layer 3)

    11.2 IP Address

    11.3 Routing table
12.
    12.1 Transport Layer (Layer 4)

    12.2 TCP (Transmission Control Protocol)

    12.3 UDP (User Datagram Protocol)

    12.4 HTTPS uses 443 and SSH uses 22
13.
    13.1 Session Layer (Layer 5)

    13.2 Establishing a session / Managing a session / Terminating a session (Any one)

    13.3 Their main purpose is to allow a communication session to recover cleanly from failures without having to restart the entire conversation from the beginning.
14.
    14.1 Presentation Layer (Layer 6)

    14.2 Encryption

    14.3 Compression
15.
    15.1 Application Layer (Layer 7)

    15.2 HTTPS (HyperText Transfer Protocol Secure)

    15.3 DNS (Domain Name System)
16. Network Layer (Layer 3)
17. Data Link Layer(Layer 2)
18.
    18.1 Data Encapsulation

    18.2 Data Decapsulation

    18.3 Network Layer (Layer 3)
19.
    19.1 Segments

    19.2 Packet(IP Packet)

    19.3 Frame

    19.4 Bits
20.

    20.1 Internet Layer

    20.2 Transport Layer
21. Application Layer, Presentation Layer and Session Layer (Layer 7, 6, and 5)
22. Link Layer or Network Access Layer
23.
    23.1 7 Layers

    23.2 4 Layers
24.

    24.1 Internet Layer

    24.2 Transport Layer

    24.3 Link Layer (Network Access Layer)
25. OSI model is a conceptual framework developed to standardise how different systems communicate over a network.
26. Network Layer (Layer 3)
27. The main responsibility of the Physical layer is to transmits raw bits between devices through a physical transmission medium such as Ethernet Cable, fibre-optic or radio signals.
28. Data Link Layer (Layer 2), The switch operates at Layer 2 and it examines destination MAC Addresses and forwards Ethernet frames to the appropriate port.
29. The Session Layer(layer 5) establishes, manages and terminates communication sessions between applications. The Presentation Layer (Layer 6) handles data representation, translation, encryption/decryption and compression/decompression.
30. Transport Layer (Layer 5)
31. TCP provides reliable delivery using acknowledgements and retransmissions. UDP does not guarantee delivery or packet ordering.
32. HTTP, HTTPS, FTP, SMTP, DNS, SSH, POP3/IMAP, DHCP (Any 2)
33. An IP address provides logical addressing, allowing devices to be identified and packets to be routed between different networks.
34. The receiver checks the FCS to detect bit errors introduced in transit, e.g. by noise or interference. It recomputes the CRC over the frame and compares the result with the FCS; if they don't match, the frame is corrupted and gets discarded. Ethernet only detects the error and doesn't retransmit, so recovery is left to higher layers such as TCP.
35. Data encapsulation is the process of adding protocol information, such as headers and sometimes trailers, to data as it moves down the network layers on the sending device.
36. Data decapsulation is the process of removing and processing protocol information, such as headers and trailers, as data moves up the network layers on the receiving device, from the Physical Layer towards the Application Layer.
37.
    37.1 Segments

    37.2 Packets (IP packets)
38. A packet is the Network Layer (Layer 3) PDU that contains source and destination IP addresses and is routed between networks. A frame is the Data Link Layer (Layer 2) PDU that encapsulates the packet with link-layer information, such as source and destination MAC addresses, and carries it across a local network link.
39. Data Link Layer (Layer 2)
40. 4 Layers, Link Layer, Internet Layer, Transport Layer and Application Layer
41. Application Layer, Presentation Layer and Session Layer (Layers 7, 6, 5)
42. Internet Layer
43. The OSI model has 7 layers, while the TCP/IP model has 4 layers. or The TCP/IP Application Layer combines the OSI Application, Presentation and Session layers.
44. Each layer on the sending computer does its job and passes the data down, adding its own header (encapsulation).
 - Application layer: The program creates the data in an agreed protocol format, such as an HTTP request. DNS is typically used first to find the server's IP address.
 - Transport layer: TCP splits the data into segments and adds source and destination port numbers, so it reaches the right process. It also numbers the bytes, uses acknowledgements and retransmissions for reliability, and controls the sending rate. UDP adds ports and a checksum but doesn't guarantee delivery.
 - Internet layer: IP puts each segment into a packet with source and destination IP addresses. Since the server is on another network, the computer's routing table says to send the packet to the default gateway (a router).
 - Network Access layer: The packet is placed in a frame with source and destination MAC addresses and an FCS, then sent as bits over cable or radio. The destination MAC is the router's, not the server's, and is typically found using ARP (in IPv4).
 - Along the way, each router removes the frame, reads the destination IP, chooses the next hop, lowers the TTL and builds a new frame. The IP addresses normally stay the same end to end (NAT is a common exception), while the MAC addresses change at every hop.
 - At the server, the process is reversed: each layer removes its header and passes the data up, until the server application receives the request.