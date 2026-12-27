"use client";

import dynamic from "next/dynamic";

const GmApp = dynamic(() => import("~~/components/GmApp"), { ssr: false });

const Home = () => {
  return <GmApp />;
};

export default Home;
