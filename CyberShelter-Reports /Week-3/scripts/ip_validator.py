
#!/usr/bin/env python3

# IP Address Validator
# Reads IP addresses from a file and checks their validity.

import argparse
import ipaddress
import os
import sys


def validate_ip_file(filename):
    """Read a file and separate valid and invalid IP addresses."""

    valid_ips = []
    invalid_ips = []

    # Check whether the file exists
    if not os.path.exists(filename):
        print(f"Error: File '{filename}' was not found.", file=sys.stderr)
        return None

    try:
        # Open the file safely using a context manager
        with open(filename, "r", encoding="utf-8") as file:

            # Read each line separately
            for line_number, line in enumerate(file, start=1):

                ip = line.strip()

                # Ignore blank lines
                if not ip:
                    continue

                try:
                    # Validate IPv4 or IPv6 address
                    ipaddress.ip_address(ip)
                    valid_ips.append((line_number, ip))

                except ValueError:
                    invalid_ips.append((line_number, ip))

    except OSError as error:
        print(f"Error reading file: {error}", file=sys.stderr)
        return None

    return valid_ips, invalid_ips


def main():

    # Configure command-line argument handling
    parser = argparse.ArgumentParser(
        description="Validate IPv4 and IPv6 addresses from a text file."
    )

    parser.add_argument(
        "-f",
        "--file",
        required=True,
        help="Path to the text file containing IP addresses (one per line)."
    )

    # Parse the arguments
    args = parser.parse_args()

    # Validate the supplied file
    result = validate_ip_file(args.file)

    if result is None:
        sys.exit(1)

    valid_ips, invalid_ips = result

    # Display the report
    print("\n===== IP VALIDATION REPORT =====")

    print(f"\nValid IP addresses: {len(valid_ips)}")

    for line_number, ip in valid_ips:
        print(f"  Line {line_number}: {ip}")

    print(f"\nInvalid IP addresses: {len(invalid_ips)}")

    for line_number, ip in invalid_ips:
        print(f"  Line {line_number}: {ip}")

    print("\n================================")


if __name__ == "__main__":
    main()
