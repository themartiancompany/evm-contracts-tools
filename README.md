[comment]: <> (SPDX-License-Identifier: AGPL-3.0)

[comment]: <> (------------------------------------------------------)
[comment]: <> (Copyright © 2024, 2025, 2026  Pellegrino Prevete)
[comment]: <> (All rights reserved)
[comment]: <> (------------------------------------------------------)

[comment]: <> (This program is free software: you can redistribute)
[comment]: <> (it and/or modify it under the terms of the GNU Affero)
[comment]: <> (General Public License as published by the Free)
[comment]: <> (Software Foundation, either version 3 of the License.)

[comment]: <> (This program is distributed in the hope that it will be)
[comment]: <> (useful, but WITHOUT ANY WARRANTY; without even the)
[comment]: <> (implied warranty of MERCHANTABILITY or FITNESS FOR)
[comment]: <> (A PARTICULAR PURPOSE. See the)
[comment]: <> (See the GNU Affero General Public License for)
[comment]: <> (more details.)

[comment]: <> (You should have received a copy of the GNU Affero)
[comment]: <> (General Public License along with this program.)
[comment]: <> (If not, see <https://www.gnu.org/licenses/>.)

# EVM Smart Contracts Tools

A full-suite collection of useful Bash and JavaScript
programs and libraries to enable seamless development
of native computer applications designed to interact
with Ethereum Virtual Machine-compatible networks. 

Particular focus has been put onto giving users the ability
to seamlessly call publicly verified smart contracts functions
same as they would do to retrieve information from any other standard
local program.

In order to do so, the `evm-contract-call` program obtains networks'
informations from the
[EVM Chains Info](
  https://github.com/themartiancompany/evm-chains-info)
and 
[EVM Chains Explorers](
  https://github.com/themartiancompany/evm-chains-explorers)
programs and automatically retrieves eventually missing smart
contracts artifacts from online sources using the
[EVM Contracts ABI Get](
  https://github.com/themartiancompany/evm-contracts-abi-get)
utility.

The `evm-contract-call` program uses the 
[Ethers](
  https://github.com/ethers-io/ethers.js)
JavaScript library to
communicate with Ethereum Virtual Machine-compatible
blockchain networks and integrates natively with
and depends on the
[EVM Wallet](
  https://github.com/themartiancompany/evm-wallet),
but it's also possible to directly provide seeds files.

The tools are a required software dependency for
[libEVM](
  https://github.com/themartiancompany/libevm).


## Installation

The tools in this source repo
can be installed from source using GNU Make.

```bash
make \
  install
```

The collection has been officially published
on the the uncensorable
[Ur](
  ur.humaninstrumentalityproject.org)
user repository and application store as
`evm-contracts-tools`.
The source code is published on the
[Ethereum Virtual Machine File System](
  https://github.com/themartiancompany/evmfs)
so it can't possibly be taken down.

To install it from there just type

```bash
ur \
  evm-contracts-tools
```

The package has been released on the
[NodeJS Package Registry](
  https://npmjs.com/package/evm-contracts-tools)
as well as `evm-contracts-tools` and can be installed
with

```bash
npm \
  install \
    evm-contracts-tools
```

The NPM Registry package does not include the Bash code
and it's fully in Javascript.

A censorable HTTP Github mirror of Ur universal recipe,
containing a full list of the software dependencies needed to run the
tools, is hosted on
[evm-contracts-tools-ur](
  https://github.com/themartiancompany/evm-contracts-tools-ur).

The Martian Company's Github HTTP mirror of the git source code
repository is on
[`themartiancompany/evm-contracts-tools`](
  https://github.com/themartiancompany/evm-contracts-tools).

Be aware the mirrors could go offline any time as Github and more
in general all HTTP resources are inherently unstable and censorable
so always refer to the EVMFS resources first.


## Documentation

Manuals are available in HTML format on
[`evm-contracts-tools.man.humaninstrumentalityproject.org`](
  https://evm-contracts-tools.man.humaninstrumentalityproject.org)
and on the
[Github Pages](
  https://themartiancompany.github.io/evm-contracts-tools-man)
of
[`man`](
  https://github.com/themartiancompany/evm-contracts-tools-man)
submodule directory.

If you are using or you are willing to use EVM Contracts
Tools in your program you may be interested in also looking
at the
[LibeEVM Library](
  https://libevm.humaninstrumentalityproject.org)
and to its
[documentation](
  https://libevm.docs.humaninstrumentalityproject.org).


## License

EVM Contracts Tools is released by Pellegrino Prevete
under the terms of the
[GNU Affero General Public License version 3](
  COPYING).
