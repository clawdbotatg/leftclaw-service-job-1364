# gm

A tiny Base dApp: say gm onchain and watch the counter grow.

## Live App

https://bafybeicawqpqwjqvvdmxzlhcyuyh35jro6vzmxtciamgnpbrsusz7pswaa.ipfs.community.bgipfs.com/

## Contracts

| Contract | Address | Explorer |
|---|---|---|
| GmGreeter | `0x19fd91ba6e5660160df822350ed8aac847263845` | [basescan](https://basescan.org/address/0x19fd91ba6e5660160df822350ed8aac847263845) |

Contract verified on Sourcify (exact match).

## What it does

- Anyone can call `gm()` to increment the global counter
- The counter is displayed live on the page
- Fully onchain, fully permissionless, fully open

## Run locally

```bash
yarn install
yarn chain                     # local anvil chain in one terminal
yarn deploy                    # deploy contracts to local chain
yarn start                     # frontend at localhost:3000
```

## Deploy frontend to IPFS

```bash
cd packages/nextjs
NEXT_PUBLIC_PRODUCTION_URL="https://<CID>.ipfs.community.bgipfs.com" \
  NEXT_PUBLIC_IPFS_BUILD=true \
  NEXT_PUBLIC_IGNORE_BUILD_ERROR=true \
  yarn build
npx bgipfs upload out
```
