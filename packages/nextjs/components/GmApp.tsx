"use client";

import { useAccount, useChainId, useSwitchChain } from "wagmi";
import { base } from "viem/chains";
import { useConnectModal } from "@rainbow-me/rainbowkit";
import { Address } from "@scaffold-ui/components";
import { useScaffoldReadContract, useScaffoldWriteContract } from "~~/hooks/scaffold-eth";
import { useWriteAndOpen } from "~~/hooks/scaffold-eth/useWriteAndOpen";
import { notification } from "~~/utils/scaffold-eth";

const GM_GREETER_ADDRESS = "0x19fd91ba6e5660160df822350ed8aac847263845";

export default function GmApp() {
  const { isConnected } = useAccount();
  const chainId = useChainId();
  const { switchChain } = useSwitchChain();
  const { openConnectModal } = useConnectModal();

  const { data: gmCount } = useScaffoldReadContract({
    contractName: "GmGreeter",
    functionName: "gmCount",
  });

  const { writeContractAsync, isMining } = useScaffoldWriteContract({
    contractName: "GmGreeter",
  });

  const { writeAndOpen } = useWriteAndOpen();

  const onCorrectNetwork = chainId === base.id;

  const handleGm = async () => {
    try {
      await writeAndOpen(() => writeContractAsync({ functionName: "gm" }));
    } catch {
      notification.error("Transaction failed");
    }
  };

  return (
    <div className="flex flex-col items-center grow justify-center bg-base-100 text-base-content px-5 py-10">
      <div className="flex flex-col items-center gap-10 w-full max-w-md">
        <h1 className="text-8xl font-bold tracking-tight">gm</h1>

        <div className="card bg-base-200 w-full">
          <div className="card-body items-center text-center gap-2">
            <span className="text-sm opacity-70">gm count</span>
            <span className="text-5xl font-semibold">
              {gmCount !== undefined ? gmCount.toString() : "…"}
            </span>
          </div>
        </div>

        <div className="w-full flex justify-center">
          {!isConnected ? (
            <button className="btn btn-primary btn-lg w-full" onClick={() => openConnectModal?.()}>
              Connect Wallet
            </button>
          ) : !onCorrectNetwork ? (
            <button className="btn btn-primary btn-lg w-full" onClick={() => switchChain({ chainId: base.id })}>
              Switch to Base
            </button>
          ) : (
            <button
              className="btn btn-primary btn-lg w-full"
              onClick={handleGm}
              disabled={isMining}
            >
              {isMining ? <span className="loading loading-spinner loading-sm" /> : "say gm"}
            </button>
          )}
        </div>

        <div className="flex flex-col items-center gap-2 text-sm">
          <span className="opacity-70">contract</span>
          <Address address={GM_GREETER_ADDRESS} />
        </div>
      </div>
    </div>
  );
}
