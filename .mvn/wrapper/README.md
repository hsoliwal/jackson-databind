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

## Spaces around the equals sign

The Unix wrapper also accepts spaces and tabs before a key and on either side
of `=`, so `distributionUrl = file:///build/apache-maven-3.9.9-bin.zip` works. A space inside a key
still makes it a different name. The tests above exercise these cases with
both line endings and a final line without a newline.

This follows the key formatting change in
[Apache Maven Wrapper #417](https://github.com/apache/maven-wrapper/pull/417).
The wrapper keeps its existing version and handling of duplicate keys.

## URL values written by Java

`java.util.Properties.store` escapes punctuation in a URL. The Unix launcher
accepts the escaped form `distributionUrl=file\:///offline/apache-maven-3.9.9-bin.zip` and the plain
form `distributionUrl=file:///offline/apache-maven-3.9.9-bin.zip`. The offline tests exercise
both forms and a final line without a newline.
This follows the URL behavior described in
[Apache Maven Wrapper #504](https://github.com/apache/maven-wrapper/pull/504).
Use single-line properties with an equals sign. Unicode escape decoding
and line continuations are outside this test.
