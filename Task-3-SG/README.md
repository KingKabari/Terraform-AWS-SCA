
# Task 3: Secure Security Group

## Why is allowing SSH from 0.0.0.0/0 bad practice?
Allowing SSH access from '0.0.0.0/0' means anyone on the internet can attempt to connect to your server. This exposes the instance to constant brute-force attacks and vulnerability scanning. 

**Best Practice:** SSH should be restricted to a specific IP address or a trusted internal network range to ensure that only authorized users can access the server's management port.
EOF
