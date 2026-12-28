# Network Protocols
- A network protocol is a set of rules that governs how devices communicate, exchange and interpret data over a network.
- Two programs can communicate using network protocols, although protocols can also govern communication between other network entities.
- These rules specify things such as how data is formatted, how messages are transmitted and interpreted, how devices respond to messages and how certain communication errors are handled.

#### Why do we need protocols?
- *i.e Suppose two computers communicating without agreeing on how messages should be structured or interpreted, without protocols there will be unclear message format and meaning but with protocols there will be consistent communication and interpretation.*
- Protocols allow different devices, operating systems and network equipment to communicate using agreed rules.

#### Examples of protocols

|Protocol|Main purpose|
|:------:|:----------:|
|ARP|Resolves local IPv4 addresses to link-layer addresses|
|ICMP|Communicates IP-related errors and diagnostic information|
|DHCP|Automatically provides network configuration|
|DNS|Resolves domain names to IP addresses and other records|
|HTTP|Transfers web resources|
|HTTPS|Secures HTTP communication|
|SSH|Provides secure remote access|
|FTP|Transfers files|

- Protocols operate at different layers

|TCP/IP layer|Examples|
|:----------:|:------:|
|Application|HTTP, DNS, DHCP, SSH, FTP|
|Transport|TCP, UDP|
|Internet|IP, ICMP|
|Link|Ethernet, Wi-Fi, ARP|

- ARP is commonly associated with the link layer in the TCP/IP model.

## ARP
- ARP stands for Address Resolution Protocol
- ARP is a protocol used in IPv4 networks to discover the MAC address associated with a known IPv4 address on the local network.

**In simple terms:**

- IP address tells us which device we want to communicate with.
- MAC address is needed to deliver the Ethernet frame to the correct interface on the local link.
- ARP helps us discover the MAC address.

*Why do we need ARP? Your laptop has: Device IPv4 address Your laptop 192.168.0.253 Your router	192.168.0.1 Suppose your laptop wants to send data to the router. Your laptop knows the router's IP address, but it needs the router's MAC address to construct the Ethernet frame.*

### How ARP works
![How ARP works](../assets/How%20arp%20works.png){#fig:arp width=70%}

- The laptop can now use that MAC address when sending frames to the router.
- **ARP Request** - Asks which MAC address belongs to an IPv4 address.
- **ARP Reply** - Provides the requested MAC address.
- Broadcast	Sends a frame to all devices on the local broadcast domain.
- ARP Cache	Stores recently learned IP-to-MAC mappings.

- **NOTE:** ARP requests are broadcast, but ARP replies are normally unicast to the requesting device.

### Practical ARP on Arch Linux
```bash
ip neigh
```

![ip neigh](../assets/ip_neigh.png){#fig:ip-neigh width=75%}
- The image above displays the neighbor's entry.
- **192.168.0.1** is the neighbour's IPV4 address.
- **dev** - Network device/interface.
- **wlp2s0** - The name of your Wi-Fi network interface.
- **lladdr** is the neighbour's link-layer address.
- REACHABLE - Linux considers the neighbour reachable based on recent confirmation.

## Exercises
1. What is a network protocol?
2. Why are network protocols necessary for communication between devices?
3. State the main purpose of each protocol:

    3.1 DNS

    3.2 DHCP

    3.3 ARP
4. At which TCP/IP layer does each protocol operate?

    4.1 ICMP

    4.2 HTTP
5. Explain the difference between the following, Give the main purpose of each:

    5.1 IP address

    5.2 MAC address

    5.3 Default gateway
6. Your laptop wants to communicate with another device on the same IPv4 subnet. Which protocol helps your laptop discover that device's MAC address, and what information does it use to perform the lookup?
7. Your laptop wants to communicate with a device on the same IPv4 subnet. Why does it need ARP if it already knows the destination's IP address?
8. What is the difference between an ARP Request and an ARP Reply?
9. Your laptop wants to communicate with a device outside its local IPv4 subnet. Will ARP resolve the MAC address of the remote destination or the MAC address of the default gateway? Explain why.
10. What is the purpose of the ARP cache?
11. Explain the following fields from your neighbour table:
```text
192.168.0.1 dev wlp2s0 lladdr [MAC] REACHABLE
```

    11.1 dev wlp2s0

    11.2 lladdr

    11.3 REACHABLE
12. Can ARP resolve the MAC address of a device located on a different subnet directly? Explain your answer.

## Solutions
1. A network protocol is an agreed set of rules that lets two programs communicate.
2. Network protocols are necessary because they provide agreed rules for exchanging and interpreting data, allowing devices to understand each other's messages.
3.
    3.1 DNS resolves domain names to IP addresses and other records.

    3.2 DHCP automatically provides network configuration.

    3.3 ARP resolves local IPv4 addresses to link-layer addresses.
4.
    4.1 Internet Layer

    4.2 Application Layer
5.
    5.1 IP address main purpose is to enable end-to-end communication and routing of data packets across networks including the internet.

    5.2 MAC address main purpose is to identify a specific physical network interface on the local network segment so that frames can be delivered correctly within the same LAN or broadcast domain.

    5.3 Default gateway main purpose is to forward traffic from your local network to destinations outside your subnet (most commonly the internet or other remote networks).
6. ARP (Address Resolution Protocol) uses the destination's IPv4 address to find the corresponding MAC address. Your laptop applies its subnet mask to confirm that the destination is on the same subnet, so it can deliver the frame directly rather than through the default gateway. It checks its ARP cache for an existing IP-to-MAC mapping.
If there is none, it broadcasts an ARP request to MAC address ff:ff:ff:ff:ff:ff, essentially asking "Who has 192.168.1.20? Tell 192.168.1.10." The request includes the sender's IP and MAC addresses. Every device in the broadcast domain receives it, but normally only the owner of the target IP responds, with a unicast ARP reply containing its MAC address.
Your laptop caches the mapping for a limited time and uses that MAC address as the destination in the Ethernet (or Wi-Fi) frame. The broadcast is needed because your laptop does not yet know which MAC address to send to. IPv6 uses Neighbor Discovery Protocol (NDP) instead of ARP.
7. ARP, ARP is needed because knowing the destination's IPv4 address alone does not provide its MAC address. ARP resolves the IPv4 address to a MAC address so that frames can be delivered to the correct interface on the local network.
8. - ARP Request: A broadcast message used to discover the MAC address associated with a known IPv4 address on the local network. ARP Reply: Normally a unicast message containing the requested IPv4-to-MAC address mapping.
9. ARP resolves the MAC address of the default gateway because the remote destination is outside the local subnet. The laptop sends the frame to the gateway, which forwards the IP packet towards the remote destination.
10. The ARP cache stores recently learned IPv4-to-MAC mappings, so your laptop doesn't have to broadcast an ARP request before every frame. This cuts delay and broadcast traffic on the network.
11.
    11.1 **dev wlp2s0** is the network interface through which this neighbour is reached. wl means wireless LAN, p2 is PCI bus 2 and s0 is slot 0, following Linux's predictable interface names.

    11.2 **lladdr** stands for link-layer address, the neighbour's MAC address on Ethernet or Wi-Fi. It's what goes in the destination field of frames sent to 192.168.0.1.

    11.3 **REACHABLE** means the kernel has recently confirmed that the neighbour is reachable, so it uses the cached MAC without checking again. After a short time without confirmation (about 30 seconds by default, with some randomisation), the entry becomes STALE. That doesn't mean it's wrong, only that it will be rechecked when next used.
12. No. ARP operates only within the local broadcast domain because ARP requests are link-layer broadcasts that routers do not forward to other networks. To communicate with a device on a different subnet, the sender uses ARP to obtain the MAC address of its default gateway, which then forwards the IP packet towards the remote destination.