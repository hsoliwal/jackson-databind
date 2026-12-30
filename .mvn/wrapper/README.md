<!-- SPDX-License-Identifier: Apache-2.0 -->
# Maven wrapper properties

The Unix wrapper reads the last property even when the file ends immediately after its value.
A later `distributionUrl` replaces an earlier one. An empty or missing URL is an error.

Run `sh .mvn/wrapper/test-properties.sh` from the project root. To test another shell,
pass its name as the first argument, for example `sh .mvn/wrapper/test-properties.sh bash`.

The test copies the wrapper into a temporary directory, creates a local cache with a
stand-in Maven executable, and checks argument forwarding. It covers LF, CRLF, a final
line without a newline, repeated keys and missing or empty URLs. The wrapper runs with
only local tools on its search path and a file URL. It never needs a Maven download.
