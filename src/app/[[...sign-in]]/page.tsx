"use client";

import Image from "next/image";
import Link from "next/link";

const LoginPage = () => {
  return (
    <div className="h-screen flex items-center justify-center bg-lamaSkyLight">
      <div className="bg-white p-12 rounded-md shadow-2xl flex flex-col gap-4 min-w-[320px]">
        <h1 className="text-xl font-bold flex items-center gap-2">
          <Image src="/logo.png" alt="" width={24} height={24} />
          SchooLama
        </h1>
        <h2 className="text-gray-400">Local demo mode</h2>
        <Link
          href="/admin"
          className="bg-blue-500 text-white my-1 rounded-md text-sm p-[10px] text-center"
        >
          Open Admin Dashboard
        </Link>
      </div>
    </div>
  );
};

export default LoginPage;
