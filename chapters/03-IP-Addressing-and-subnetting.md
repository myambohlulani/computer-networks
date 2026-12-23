---
header-includes:
  - \usepackage{float}
  - \usepackage{amsmath}
  - \floatplacement{figure}{H}
---

# IP Addressing and Subnetting
## IP Addressing
- *IP* stands for Internet Protocol
- An IP Address is a logical address assigned to a network interface so that it can be identified and communicate with other devices on an IP network.
- An IP address helps identify the source and destination of network packets.
- Example: 192.168.1.0

#### Why do we need IP addresses?
- *Suppose you have three computers connected to the same network computer A of IP Address 192.168.1.10, computer B of ip address 192.168.1.20 and computer C of ip address 192.168.1.30*
- When computer A wants to communicate with computer B, the IP address helps identify the intended destination.
- Without logical addressing, routers would not have the information they need to route IP packets to their destinations.

### IP address vs MAC address
- A MAC Address is a hardware-level address associated with a network inter-
face, It is used to identify network interfaces on a local network.
- An IP Address is a logical address assigned to a network interface so that it can be identified and communicate with other devices on an IP network.

|IP Address|MAC Address|
|----------|-----------|
| - Used by Layer 3(Network Layer)| - Used by Layer 2(Data Link Layer)|
| - Used for routing between networks.| - Used for delivery across a local link|
| - Can change depending on a network configuration| - Usually associated with a network interface|
| -Logical Address| - Link Layer Address|

**NOTE:** MAC addresses identify network interfaces at the link layer, they are not necessarily permanently fixed in hardware because they can be changed or randomised.

### IPv4 Addressing
- An IPv4 *is a 32-bit Address divided into 4 groups called **octets***.
- Example: *192.168.1.10*
- Each Octet represents 8 bits

![192.168.1.10 divided into Octets](../assets/ip_192_168_1_10_octets_8_bits_label.png){#fig:octet width=70%}

- Each octet can have a decimal value **between 0 and 255**, both included.
- 8 bits can represent $2^{8} = 256$ so range becomes $\lbrack 0, 255 \rbrack$.
- Each Octet is represented using 8 binary bits.
- Using 192.168.1.10
$$
 \begin{aligned}
    192 &= (11000000)_2 \\
    168 &= (10101000)_2 \\
    1   &= (00000001)_2 \\
    10  &= (00001010)_2 \\
 \end{aligned}
$$
- so basically a complete IPv4 Address of 192.168.1.10 is

    11000000.10101000.00000001.00001010
- Each Octet is always 8 bits, add leading 0's if necessary.

![Break down of 192.168.1.10 into its binary octet](../assets/ip_192_168_1_10_octet_breakdown.png){#fig:octetintobin width=70%}

### Public and Private IP addresses
- IPv4 addresses are commonly classified as public or private.

#### Private IP Addresses
- Private IP addresses are used inside private networks, such as home, school and office networks.
- Not every IP address can be used publicly on the Internet. The organisation that defines IPv4 addressing reserved three blocks specifically for private networks. *i.e your home router might assign your laptop: 192.168.1.10, your phone: 192.168.1.11 and your desktop: 192.168.1.12 all of these are private addresses.*

**The three reserved private blocks are:**

|Private Range|Meaning|
|-------------|-------|
|*10.0.0.0 - 10.255.255.255*| - starts with 10|
|*172.16.0.0 - 172.31.255.255*| - Starts with 172, second octet starts at 16 to 31.|
|*192.168.0.0 - 192.168.255.255*| - Starts with *192.168*|

**NOTE:** Not every IPv4 Address that begins with 172 is private, the second octet must be within the range $\lbrack 16, 31 \rbrack$ and it goes the same with 192 but it must be exactly *192.168* then the last 2 octet.

#### CIDR
- **CIDR** stands for **Classless Inter-Domain Routing**.
- For now, think of CIDR notation as a shorter way of describing how large an IP address block is.
- *i.e 192.168.1.0/16 the **/16** means that the first bits identify the network portion of the address.*
- Since IPv4 is 32 bits, /16 means the network bits and the remaining 16 bits are available for host addressing within that block.
- The number after the slash is the *prefix length (CIDR notation)*.
- **Prefix length (CIDR notation)**: how many bits, counting from the left, are fixed as the network part.
- An IPv4 address has 32 bits, so the remaining bits are free to vary.

|CIDR| Network Bits| Remaining Host Bits|
|----|-------------|--------------------|
|*/8*|8|24|
|*/12*|12|20|
|*/16*|16|16|

- So given 192.168.0.0/16 means reserve the first 16 bits(2 octets) and use the other remaining 16 bits.
- 10.0.0.0/8 means reserve the first octet(first 8 bits) and use the remaining 24 bits(3 octets). This one is the largest amongst the 3 private blocks.
- 172.16.0.0/12 means reserve the first 12 bits and use the remaining 20 bits.
- The three private IPv4 address blocks, 10.0.0.0/8, 172.16.0.0/12 and 192.168.0.0/16, are called the **RFC 1918 ranges**, after the Internet standards document that reserves them.
- Remember private addresses are not directly routable over the public Internet, why?
- private IPv4 addresses not directly routable over the public Internet mainly because they aren't unique, and by agreement(RFC 1918) Internet routers don't carry routes for them. Millions of networks use the same addresses, such as 192.168.1.10, at the same time. If a packet on the public Internet were destined for that address, a router would have no way of knowing which network you meant. ISPs therefore don't advertise these ranges to each other through BGP, and they are expected to filter out packets that use them. A packet sent to a private address across the Internet is typically dropped. Nothing in the address bits themselves makes routing impossible. Routers can and do forward private addresses inside an organisation or ISP. The restriction applies between independent networks.
- How private hosts still reach the internet is through NAT (Network Address Translation), usually port-based (PAT).
- The router replaces the private source address and port with its public address and a chosen port, records the mapping in a table, and reverses it when the reply arrives.This reuse of private space also helps to conserve the limited supply of about 4.3 billion IPv4 addresses.
- **REMEMBER:** not every CIDR IPv4 address is from RFC 1918 ranges or the 3 private blocks.

#### Public Ip Addresses
- Public IP addresses are globally unique addresses used for communication across the public Internet.
- They are allocated through the Internet addressing system.
- *i.e Your home router may have a private IP address on your home network and a public IP address on its Internet-facing connection.*
- A router commonly uses NAT (Network Address Translation) to allow devices with private addresses to access the Internet.

#### Network Access Translation
- NAT or Network Access Translation is a technique commonly used by routers to translate private IP addresses into a public IP address when devices communicate with the Internet.
- NAT let many devices with private IP addresses share one public IP address.
- A router rewrites addresses (and usually ports) in packet headers as they pass through, and remembers each rewrite so it can reverse it for replies.
- Private ranges (10.0.0.0/8, 172.16.0.0/12, 192.168.0.0/16) aren't routable on the public internet, so without translation a server would have no way to reply to them.

**Practical Example:**

- *Suppose your computer have a private ip address 196.168.1.10, this ip address will help identify your computer within a local network/home wifi in this case.Your computer is gonna use this address when communicating with other devices on your local network.*
- The Router performs NAT(Your router connects your private network to the Internet.), *Suppose the router have 2 ip addresses private ip address being 192.168.1.1(used on the local network) and public ip address being 41.x.x.x(used on the internet facing side)*
- When your computer sends a packet to an Internet server, the router performs NAT.
- It translates the packet's source IP address: so since your computer ip address is 196.1.10 then it will be translated into 41.x.x.x.
- The router also keeps track of the connection and its translation information so it knows which internal device should receive the reply.
- The Internet server receives the packet with the router's public IP as its source address. When the server responds, it sends the reply to that public IP.
- The router receives the reply, checks its NAT translation information, and forwards it to your computer at 192.168.1.10.
- *so if your home has five devices: computer with private ip address of 192.168.1.10, phone with private ip address 192.168.1.11, laptop of private ip address of 192.168.1.12, Tablet with private ip address of 192.168.1.13 and lastly the TV with private ip address of 192.168.1.14. All five devices can share the router's public IP address when accessing the Internet. This is commonly done using PAT (Port Address Translation), which uses port numbers to distinguish connections.*

**Take away**: NAT allows devices using private IP addresses to communicate with the public Internet by translating their private addresses to a public address.

### IPv4 network and host portions.
- An IPv4 address has two logical parts:
    - Network portion: Identifies the network.
    - Host portion: Identifies a particular interface within that network.
- *i.e Consider 192.168.1.10/24 The /24 tells us that the first 24 bits belong to the network portion, while the remaining 8 bits belong to the host portion.*

![example of 192.168.1.10/24](../assets/network_host_labels_bits_binary.png){#fig:network-portion width=70%}

- Devices on the same IP network share the same network portion, but have different host portions (assuming distinct addresses)
- The /24 is called the **prefix length**.
- so given 192.168.x.x/24 means the first 24 bits/3 octets belongs to the network portion and the last octet/8 bits belong to the host portion.

### IPv4 address classes
- Historically IPv4 addresses were divided into five classes.

| Class| First Octet Range| Default subnet mask|
|------|------------------|--------------------|
| A|1-126|255.0.0.0|
| B|128-191|255.255.0.0|
| C|192-223|255.255.255.0|
| D|224-239|Multicast|
| E|240–255|Experimental/reserved|

- Classes A, B and C were used for traditional unicast addressing.
- Class D is used for multicast.
- Class E is reserved for experimental purposes.
- 127.0.0.0/8 is reserved for loopback, so it is excluded from ordinary Class A assignment.

**NOTE:** Modern networks mostly use CIDR, rather than relying on the old class system.

### Subnet Masks
- A subnet mask tells us which bits of an IPv4 address represent the network portion and which represent the host portion.
- *i.e If IP address is 192.168.1.10 then the Subnet Mask becomes 255.255.255.0 .In binary this subnet mask is 11111111.11111111.11111111.00000000*
- **NOTICE:** *1 bits represent the network portion and 0 bits represent the host portion. Therefore the Network portion is 192.168.1 and the Host portion is 10.*
- A subnet mask works together with an IP address to determine which network an interface belongs to.
- **Take Away:** The IPv4 address tells us which address an interface has and The subnet mask tells us which part of that address identifies its network and Network address is basically both IP Address AND subnet mask combined.

### CIDR notation
- CIDR stands for Classless Inter-Domain Routing.
- It provides a shorter way of writing an IP address together with its network **prefix length**.
- *i.e Suppose you have IP address 192.168.1.10/24, **/24** means 24 bits identify the network portion and the 8 bits identify the host portion and the equivalent subnet mask is 255.255.255.0 .*

**Common CIDR Notation:**

|CIDR|Subnet Mask|Network Bits| Host Bits|
|:--:|:---------:|:----------:|:--------:|
|/8|255.0.0.0|8|24|
|/16|255.255.0.0|16|16|
|/24|255.255.255.0|24|8|
|/25|255.255.255.128|25|7|
|/26|255.255.255.192|26|6|
|/30|255.255.255.252|30|2|

**NOTE:** CIDR is not limited to /8, /16, and /24. Prefix lengths can range from **/0** to **/32** in IPv4.

### Understanding Subnetting
- Subnetting uses the concept: *a prefix determines how many bits belong to the network and how many belong to hosts* to divide one larger network into smaller networks.
- A subnet mask *identifies which bits of an IPv4 address belong to the network portion and which belong to the host portion*.
- Subnetting *is the process of taking an existing network and dividing it into smaller networks*.
- Subnet Mask and Subnetting relates to each other this way: The subnet mask (or CIDR prefix) determines the size of each subnet and Subnetting uses that information to divide networks.
- So basically, Subnet mask defines the network/host boundary meanwhile Subnetting uses network boundaries to create smaller networks.
- The main purpose of subnetting is to divide one large IPv4 network into smaller, separate logical networks so that it is easier to manage and uses address space more efficiently.

**Purpose of Subnetting:**

- **Smaller broadcast domains**: A broadcast stays within its own subnet, so fewer hosts have to process it.
- **Efficient addressing**: Each subnet can be sized to what a group needs, especially with variable-length subnet masks (VLSM).
- **Security and isolation:** Traffic between subnets must pass through a router or layer 3 device, where access rules can filter it.
**Easier management:** Subnets can mirror departments, floors or sites, which makes faults easier to locate.

**NOTE:** Subnetting doesn't create any new addresses. It reorganises the existing block, and slightly reduces the usable host count because every subnet needs its own network and broadcast addresses.

- *Suppose an organisation has 192.168.1.0/24, It has 256 total address combinations($2^{8} = 256$). Instead of using one large network, the organisation could divide it into four smaller **/26 subnets**.Each /26 subnet contains 64 total addresses.*

![One /24 network divided into four /26 subnets](../assets/slash24_four_slash26_subnets_list.png){#fig:subnetting width=70%}

**Explanation of the image:**

- The original network is 192.168.1.0/24, The /24 means that the 24 bits are used for the network portion and 8 bits are used for the host portion therefore there are ($2^8 = 256$) total address combinations.
- The addresses range from 192.168.1.0 to 192.168.1.255. notice that the first 3 octets are intact and remain unchanged but the one that is changing is the decimal value of the last octet which will ranges from 0 to 255.
- So we want to divide our network into 4 smaller networks so we change the prefix from /24 to /26. We use 26 Because we want four subnets. We need 2 additional network bits, $2^{2} = 4$ subnets. So we borrow 2 bits from the original 8 host bits and now the original host bits will have 6 instead of 8 and the network will have 26 bits.
- Since we have 6 host bits, we are gonna have $2^{6} = 64$ total addresses per subnet.
- Each subnet gets a block of 64 consecutive addresses.

    - Subnet 1: 192.168.1.0 to 192.168.1.63

    - Subnet 2: 192.168.1.64 to 192.168.1.127

    - Subnet 3: 192.168.1.128 to 192.168.1.191

    - Subnet 4: 192.168.1.192 to 192.168.1.255
- Notice how each subnet starts immediately after the previous subnet ends: Subnet 1 ends at .63 and Subnet 2 starts at .64 and ends at .127, Subnet 3 starts at .128 and ends at .191, Subnet 4 starts at .192. and ends at .255.
- Together, they cover the entire original /24 network without overlapping.
- Each /26 contains 64 total addresses, but in a conventional IPv4 subnet, First address = Network address, Last address = Broadcast address and addresses between them = Usable host addresses.
- *i.e subnet 1, the network address is 192.168.1.0, first usable host is 192.168.1.1 and the last usable host is 192.168.1.62 and the broadcast address is 192.168.1.63*.
- Therefore, each /26 normally has 62 usable host addresses.
- The trade-off is fewer usable hosts. A /24 has 254, while four /26s have $4 \times 62 = 248$ in total, because each subnet reserves its own network and broadcast addresses.

### Network address and broadcast address
- These are two important addresses in every conventional IPv4 subnet.
- *i.e Consider 192.168.1.0/26, the address 192.168.1.0 is a network address, first usable host address is 192.168.1.1, last usable host is 192.168.1.162 and the broadcast address is 192.168.1.63.*
- The **Network address** identifies the subnet itself, Its host bits are all 0 and it is not normally assigned to an individual host.
- The **Broadcast address** is used to send a packet to all hosts on that IPv4 subnet, Its host bits are all 1 and it is not normally assigned to an individual host.
- The **Usable host addresses**, these are the addresses between the network and broadcast addresses. For a conventional subnet with 6 host bits, $2^{6} - 2 = 62$, We subtract 2 because the network and broadcast addresses are reserved.

### IPv6 addressing
#### IPv6 Characteristics
- IPv6 uses 128-bit addresses.
- Written in hexadecimal.
- Divided into eight groups called hextets.
- Each hextet contains 16 bits.
- Groups are separated by colons :.

*i.e of IPv6, 1234:56d2:0000:0000:0000:ff00:0042:1111*

- Unlike IPv4, IPv6 has an enormous address space.

#### IPv4 vs IPv6
|Feature|IPv4|IPv6|
|:-----:|:---:|:---:|
|Address size| 32 bits| 128 bits|
|Notation| Decimal| Hexadecimal|
|Separator| dots|colons|
|Groups|4 octets|8 hextets|
|Broadcast|Supported|Not supported|
|Address space|Smaller|Much larger|
|Example| 192.168.1.10|2001:db8::1|

#### IPv6 address compression
- IPv6 allows leading zeros in a hextet to be removed.
- *i.e fe80:0000:0000:0000:0204:00ff:fe9a:0b10 can be compressed into fe80::204:ff:fe9a:b10*
- Steps for compression: from the original IPv6, remove the leading zeros then it becomes **fe80:0:0:0:204:ff:fe9a:b10**.
- Replace the run(consecutive) zeros group with **::** then it becomes **fe80::204:ff:fe9a:b10**.
- :: is called zero compression.
- You can only use zero compression once meaning that it cannot appear more than once.
- If there is a tie of zero's compress the first one (0:0:0:4a:0:0:0:1c2f becomes ::4a:0:0:1c2f)
- Why use only one ::? A second comma compressor would make the address ambiguous. A device expands :: by counting the groups that are written and filling in zeros until there are 8. With one ::, there's only one possible result.

#### IPv6 Structure

An IPv6 address contains:

- 128 bits in total.

- 8 groups called hextets.

- Each hextet contains 16 bits.

- Each hextet is written in hexadecimal.

- Colons (:) separate the hextets.

- Since each hextet contains 16 bits, $8 \times 16 = 128$ bits

#### IPv6 address types
- There are three important IPv6 address types:

    1. **Unicast** - identifies one network interface. A packet is delivered to that specific interface.

    2. **Multicast** - identifies a group of interfaces. A packet is delivered to members of that group.

    3. **Anycast** - assigned to multiple interfaces. A packet is delivered to one interface, typically the nearest according to routing.
- **NOTE:** IPv6 does not use broadcast. Multicast serves many of the purposes that broadcast serves in IPv4.

#### IPv6 address scopes
- Global Unicast(GUA) - globally routable addresses, similar to public IPv4 addresses.
- Unique Local(ULA) - intended for private communication within organisations or local networks, similar in purpose to private IPv4 addresses.
- Link-Local(LLU) - used for communication on the same local link, routers do not forward these addresses.
- Unique Local Addresses (ULA) are intended for private communication within organisations and local networks.
- Global Unicast $\rightarrow$ globally routable.
- Unique Local $\rightarrow$ private/internal communication.
- Link-Local $\rightarrow$ communication on the same local link.
- *i.e fe80::1 is an example of a Link-Local IPv6 address.*

#### Practical
- You can inspect your machine ipv6 addresses using:
```bash
ip -6 addr
```
- To display both IPv4 and IPv6:
```bash
ip addr
```

- inet $\rightarrow$ IPv4 address.
- inet6 $\rightarrow$ IPv6 address.
- *fe80::* is a commonly Link-Local IPv6 address.

#### IPv6 address configuration
- IPv6 addresses can be assigned in two common ways:
1. SLAAC (Stateless Address Autoconfiguration) - A device can configure its own IPv6 address using information advertised by a router.
2. DHCPv6 - A DHCP server provides IPv6 configuration information to devices.

## Subnetting
- In this section we will calculate the number of subnets and usable hosts.
- The advanced version is coming soon, This is a continuation of doing the basics of subnetting.
- When subnetting, we borrow bits from the host portion. Formula: number of subnets $= 2^{s}$ where s is the number of borrowed bits.
- *i.e If we change /24 to /26, Original prefix = /24, New prefix = /26, Borrowed bits = $26 - 24 = 2$*
- Therefore Number of subnets $= 2^{2} = 4$
- The number of usable hosts per subnet: usable hosts $= 2^{h} - 2$, where h is the number of the remaining host bits.
- We subtract two because the network address and broadcast address are normally reserved.
- For /26, Host bits = 32 - 26 = 6, Total addresses = $2^{6} = 64$, usable hosts = 64 - 2 = 62.

#### Subnet block size
- The block size tells us how far apart consecutive subnet network addresses are.
- An IPv4 address has four octets, and each octet contains 8 bits.
- An octet can represent values from 0 to 255. That gives us: $2^{8} = 256$
- There are 256 possible values, even though the highest value is 255.
- Therefore, 256 is always used when calculating block size in an octet.
- Suppose we are working with /27, A prefix /27 means that it have 27 network bits and 5 host bits.
- The subnet mask for /27 is 255.255.255.224, why is the last octet 224?
- The first 24 bits are completely occupied by the first three octets therefore 11111111.11111111.11111111
- We need 3 more network bits from the last octet therefore 11100000, convert the value into decimal then you get 224.
- Therefore the mask becomes 255.255.255.224
- To calculate the block size, We subtract the subnet mask's interesting octet from 256: $256 - 224 = 32$ and this means  that each subnet advances by 32 addresses.
- so for a network 192.168.5.0/27, the network addresses becomes 192.168.5.0, 192.168.5.32, 192.168.5.64, 192.168.5.96,192.168.5.128, 192.168.5.160, 192.168.5.192, 192.168.5.224
- Block size = 256 - mask value

**REMEMBER:** the broadcast address is one address before the next subnet begins.

#### Subnetting across octets
- So far, we've subnetted /24 networks into /27 networks. The subnetting happened in the fourth octet.
- But what happens when we subnet a /16 network into /20?
- The subnet mask becomes 255.255.240.0 .
- Notice that the interesting octet is now the third octet, not the fourth. Block size = 256 - 240 = 16
- The third octet therefore increases in steps of 16.
- For 172.16.0.0/20, the network addresses begin at 172.16.0.0, 172.16.16.0, 172.16.32.0, 172.16.48.0
- The same block-size principle applies, only the octet we're working in changes.
- When we say add 1 to an IP address, we mean move to the very next address, not automatically increase the third octet.
- so for network address 172.16.32.0/20

```text
    172.16.32.1  ← first usable address
    172.16.32.2
    172.16.32.3
    ...
    172.16.32.255
    172.16.33.0  ← only after the fourth octet reaches 255
```
- Think of it like counting: after 32.0 comes 32.1, not 33.0. Why? Because the fourth octet is still available for host addresses in this /20 subnet. The third octet only increases when the fourth octet has completed its count.

## Practical IP Addressing on Arch Linux
### Network Interfaces
- A network interface is a software-visible connection through which your computer communicates with a network.
- A computer might have several interfaces:

    1. Ethernet interface - wired network connection.

    2. Wi-Fi interface - wireless network connection.

    3. Loopback interface - internal communication within your own computer.

    4. Virtual interfaces - created by VPNs, containers and virtual machines.

A Linux machine might have these interfaces:

|Interface|Job?|
|:-------:|:--------------:|
|lo|Loopback|
|wlan0|Wi-Fi|
|eth0|Ethernet|

- Modern Linux systems commonly use predictable interface names, such as wlp2s0 and enp3s0.

#### Loopback Interface
- The loopback interface is a special virtual network interface that allows your computer to communicate with itself.
- Its IPv4 address is always 127.0.0.1
- Its IPv6 address is ::1
- When an application connects to 127.0.0.1, it communicates with a service running on the same computer rather than sending traffic to another machine.
- The loopback allows applications on your machine to communicate with other applications on the same machine.

```bash
ip link
```
- This command displays your network interfaces and their link-layer properties.
- Suppose you execute it and get the following output:

![example of ip link output](../assets/ip_link_terminal.png)

**Walkthrough of the image:**

|Interface|Purpose|Current state|
|:-------:|:-----:|:-----------:|
|lo|Loopback|UP|
|enp3s0|Ethernet|DOWN|
|wlp2s0|Wi-Fi|UP|
|docker0|Docker virtual bridge|DOWN|

- enp3s0 is the wired network interface.
- NOTE: UP - The interface is administratively enabled and NO-CARRIER - It isn't detecting a physical network connection that's why its down.

- wlps20 is the WI-FI.
- NOTE: UP: Administratively enabled, LOWER_UP: The underlying wireless link is active and DORMANT: The interface is waiting for or subject to additional connection-state information.

- docker0 is the docker bridge.
- This is a virtual network bridge created by Docker and zIt allows containers to communicate through a virtual network.

|State|Meaning|
|:---:|:-----:|
|UP|Interface is administratively enabled.|
|LOWER_UP|Underlying link is operational.|
|NO-CARRIER|No underlying connection/carrier detected.|
|DOWN|Interface's operational state is down.|

- **NOTE:** An interface can be administratively UP while its operational state is DOWN AND that's exactly what we see with enp3s0.

### Finding Your IP

## Exercises
1. What is the primary purpose of an IP address in computer networking?
2. What is the main difference between an IP address and a MAC address?
3. How many bits make up an IPv4 address, and how many bits are in each octet?
4. What is the minimum and maximum decimal value that a single IPv4 octet can contain?
5. State whether each of the following IPv4 addresses is valid or invalid. Give a reason for each invalid address.

    5.1 172.20.14.3

    5.2 192.168.300.1

    5.3 10.1.1

    5.4 127.0.0.1

    5.5 200.10.5.256

    5.6 1.2.3.4

    5.7 192.168..10

    5.8 169.254.10.20

    5.9 172,16,0,1

    5.10 224.0.0.5
6. Classify each of the following IPv4 addresses as private or public or neither, and justify your answer.

    6.1 192.168.1.10

    6.2 192.160.1.10

    6.3 10.10.10.10

    6.4 8.8.8.8

    6.5 172.16.10.10

    6.6 172.22.0.1

    6.7 172.32.10.11

    6.8 0.0.0.0

    6.9 192.16.0.1

    6.10 172.31.0.1

    6.11 192.168.0.0/16
7. Why are private IPv4 addresses not directly routable over the public Internet?
8. List the three RFC 1918 private address ranges ordered in any order.
9. List the three RFC 1918 private address ranges in CIDR notation, ordered from the smallest block to the largest.
10. In the address 192.168.1.10/24

    10.1 What is the network portion?

    10.2 What is the host portion?
11. Which IPv4 address class is traditionally associated with the default subnet mask 255.255.255.0?
12. Which IPv4 address class is used for multicast addressing?

    A. Class A

    B. Class B

    C. Class D

    D. Class E
13. In the subnet mask 255.255.255.0, how many bits are used for the network portion?
14. What is the main purpose of the Subnet Mask?
15. Consider this IPv4 Address 192.168.1.10/26

    15.1 What is the network bits?

    15.2 What is the host bits?

    15.3 What is the number of possible host-bit combinations?
16. An IPv4 address has the prefix /24. How many bits remain available for the host portion?
17. An IPv4 address has the prefix /26.

    17.1 How many host bits remain?

    17.2 how many possible combinations can those bits represent?
18. What is the main purpose of subnetting in an IPv4 network?
19. For the subnet 192.168.1.64/26

    19.1. What is its network address?

    19.2. What is its broadcast address?

    19.3. How many usable host addresses does it have?

    19.4 What is the first usable host address?
20. For the subnet 192.168.1.128/26, identify:

    20.1. Network address.

    20.2. First usable host address.

    20.3. Last usable host address.

    20.4. Broadcast address.
21. How many bits does an IPv6 address contain?
22. How many bits does each hextet in an IPv6 address contain?
23. How many hextets does a standard IPv6 address contain?
24. What separates the hextets in an IPv6 address?
25. What numbering system is used to represent IPv6 hextets?
26. What are the 16 possible symbols used in the hexadecimal numbering system?
27. Why is :: allowed only once in an IPv6 address?
28. Which IPv6 address type identifies a group of network interfaces?
29. Which IPv6 address type delivers a packet to one interface, typically the nearest according to routing, among multiple interfaces assigned the same address?
30. Does IPv6 use broadcast addresses? If not, what addressing type is commonly used for communication with a group of interfaces?
31. Which IP version provides a significantly larger address space?
32. How many times larger is the IPv6 address space compared with IPv4?
33. What is the main reason IPv6 was introduced?
34. Which IPv6 address scope is used for communication between devices on the same local link and is not forwarded by routers?
35. Which IPv6 address scope is intended for private communication within an organisation or local network, similar in purpose to private IPv4 addresses?
36. Which IPv6 address scope is globally routable across the Internet, similar to a public IPv4 address?
37. What is the purpose of a Link-Local IPv6 address?
38. What does the IPv6 prefix fe80:: commonly identify?
39. What is the IPv6 equivalent of a private IPv4 address?
40. What does SLAAC stand for?
41. What network device typically sends the Router Advertisements used by SLAAC?
42. What does DHCPv6 provide to IPv6 devices?
43. You have the network 192.168.5.0/24 and subnet it into /27 networks. How many subnets will this create?
44. How many usable host addresses are available in each /27 subnet?
45. For /26, the subnet mask is 255.255.255.192. What would the block size be?
46. Given the Network: 192.168.5.0/27, Block size: 32 The subnet network addresses are:

    A. 192.168.5.0

    B. 192.168.5.32

    C. 192.168.5.64

    D. 192.168.5.96

    What is the network address of the third subnet?
47. For the third subnet, 192.168.5.64/27, what is its broadcast address if the block size is 32?
48. What is the usable host range for 192.168.5.64/27? Give only the first and last usable IP addresses.
49. For 192.168.5.96/27, what is the network address and broadcast address?
50. For 192.168.5.128/27, calculate the:

    50.1. Network address

    50.2. Broadcast address

    50.3. First usable address

    50.4. Last usable address
51. For 172.16.0.0/20, what is the network address of the third subnet?
52. Calculate the subnet mask for /28
53. Calculate the subnet mask for /27, then calculate its block size.
54. Given 172.16.0.0/20, calculate the subnet mask and Show:

    54.1. Network bits in each octet.

    54.2. Binary subnet mask.

    54.3. Decimal subnet mask.

    54.4 Host bits in each octet.
55. For 172.16.32.0/20, what is the first usable IP address?
56. For 172.16.32.0/20 Find the following:

    56.1 Network address

    56.2 First usable

    56.3 Last usable

    56.4 Broadcast
57. What is the next subnet network address after 172.16.112.0/20?
58. Given 172.16.64.0/20, find the

    58.1 Network address.

    58.2 First usable host address.

    58.3 Last usable host address.

    58.4 network address of the subnet.

    58.5 Broadcast Address
59. A /24 network is divided into /26 subnets. How many bits have been borrowed from the host portion?
60. How many usable host addresses does each /26 subnet support?
61. A /24 network is divided into /28 subnets. How many subnets will this create?
62. How many usable host addresses does each /28 subnet support?

## Solutions
1. An IP address provides logical addressing, allowing devices to be identified and packets to be routed towards their destinations across networks.
2. - IP Address is used by the Network Layer and MAC Address is used by the Data Link Layer or
   - IP Address is used for routing between networks and MAC Address is used for delivery across a local link or
   - IP Address provides logical addressing at the Network Layer and MAC Address provides link-layer addressing at the Data Link Layer.
3. 32 bits make up IPv4 Address and 8 bits per octet.
4. Minimum value = 0 and Maximum value = 255.
5.
    5.1 Valid

    5.2 Invalid, The third octet (300) exceeds 255

    5.3 Invalid, There are only three octets

    5.4 Valid

    5.5 Invalid, The fourth octet (256) exceeds 255

    5.6 Valid

    5.7 Invalid, The third octet is missing

    5.8 Valid

    5.9 Invalid, The octets are separated by commas instead of dots

    5.10 Valid
6.
    6.1	private, its within 192.168.0.0/16.

    6.2	public, the second octet is 160 and not 168.

    6.3	private, its within 10.0.0.0/8.

    6.4 public, Its outside all private ranges (Google Public DNS).

    6.5	private, Its within 172.16.0.0/12 (second octet 16 to 31).

    6.6	private, the second octet 22 is between 16 and 31.

    6.7	public, the second octet is 32 and it is above 31.

    6.8	neither (special-use), Its reserved to mean "this host on this network" or an unspecified address.

    6.9	public, it begins with 192.16, not 192.168.

    6.10 private, the second octet is 31 and is the upper limit of the range.

    6.11 private, its in the form 192.168.x.x/16 which satisfies the RFC 1918 range or the first 2 octets begins with 192.168.
7. Mainly because they are not unique(The same private IP address can be reused in different private networks.) and under RFC 1918, these addresses are reserved for private networks and are not advertised as globally routable destinations on the public Internet.
8.  - 192.168.0.0 - 192.168.255.255
    - 10.0.0.0 - 10.255.255.255
    - 172.16.0.0 - 172.31.255.255

    **OR**

    - 172.16.0.0/12
    - 192.168.0.0/16
    - 10.0.0.0/8
9. - 192.168.0.0/16
   - 172.16.0.0/12
   - 10.0.0.0/8
10.
    10.1 192.168.1

    10.2 10
11. class C
12. C.
13. 24 bits or /24 (in CIDR Notation)
14. A subnet mask's main purpose is to divide an IP address into its network portion and its host portion.
15.
    15.1 26 bits

    15.2 6 bits

    15.3 $2^{6} = 64$ possible combinations
16. 8 bits
17.
    17.1 6 host bits

    17.2 64 possible combinations
18. The main purpose of subnetting is to divide one large IPv4 network into smaller, separate logical networks so that it is easier to manage and uses address space more efficiently.
19.
    19.1 192.168.1.64

    19.2 192.168.1.127

    19.3 $2^{6} - 2 = 62$

    19.4 192.168.1.65
20.
    20.1. 192.168.1.128

    20.2. 192.168.1.129

    20.3. 192.168.1.190

    20.4. 192.168.1.191
21. 128 bits
22. 16 bits
23. 8 Hextets
24. colons
25. Hexadecimal
26. [0-9A-Fa-f]+ or 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, A, B, C, D, E, F
27. A second comma compressor would make the address ambiguous.
28. Multicast
29. Anycast
30. No IPv6 does not use broadcast, It uses multicast to communicate with groups of interfaces.
31. IPv6
32. $\frac{2^{128}}{2^{32}} = 2^{96}$
33. The main reason was IPv4 address exhaustion. IPv6 was designed to eventually replace IPv4, but the transition is gradual because both protocols coexist.
34. Link local
35. Unique local
36. Global Unicast
37. Link-Local IPv6 addresses allow devices to communicate on the same local network link without routers forwarding that traffic.
38. Link-Local Address(LLA)
39. Unique Local Address (ULA)
40. Stateless Adress Autoconfiguration
41. Router
42. DHCPv6 provides network configuration settings.
43. Borrowed bits = 27 - 24 = 3, $2^{3} = 8$ subnets
44. h = 32 - 27 = 5, usable hosts = $2^{5} - 2 = 30$
45. $256 - 192 = 64$
46. C.
47. 192.168.5.95
48. First Usable Address = 192.168.5.65, Last Usable Address =  192.168.5.94

    - Range: 192.168.5.65 - 192.168.5.94

    - First usable address = Network address + 1

    - Last usable address = Broadcast address − 1
49. Network address = 192.168.5.96, Broadcast = 192.168.5.127
50.
    50.1. 192.168.5.128

    50.2. 192.168.5.159

    50.3. 192.168.5.129

    50.4. 192.168.5.158
51. 172.16.32.0
52. $$
    \begin{aligned}
    32 - 28 = 4 \text{host bits}\\
    \text{All first 3 octets will have 8 bits which is represented by 8 one's = 24 bits} \\
    \text{11111111.11111111.11111111.x} \\
    \text{the network bits still have 4 more bits to fill, so fill them in the last octet} \\
    \text{11111111.11111111.11111111.11110000} \\
    \text{convert it to decimal now and keep the dots} \\
    \therefore \text{Subnet mask} = \text{255.255.255.240}\\
    \end{aligned}
$$
53. 255.255.255.224, Block size = 256 - 224 = 32
54.
    54.1. 8.8.4.0

    54.2. 11111111.11111111.11110000.00000000

    54.3. 255.255.224.0

    54.4. 0.0.4.8
55. 172.16.32.1
56.
    56.1 172.16.32.0

    56.2 172.16.32.1

    56.3 172.16.47.254

    56.4 172.16.47.255
57. 172.16.128.0
58.
    58.1 172.16.64.0

    58.2 172.16.64.1

    58.3 172.16.79.254

    58.4 172.16.80.0

    58.5 172.16.79.255
59. 26 - 24 = 2 bits
60. 62
61. 28 - 24 =  4, $2^{4} = 16$ subnets
62. $2^{4} - 2 = $ 14