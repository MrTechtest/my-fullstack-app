"use client";
import { useEffect, useState } from "react";

export default function Home() {
  const [messages, setMessages] = useState<any[]>([]);

  useEffect(() => {
    // RailsのAPIからデータを取得する
    fetch("http://localhost:3000/messages")
      .then((res) => res.json())
      .then((data) => setMessages(data));
  }, []);

  return (
    <main className="p-24">
      <h1 className="text-4xl font-bold mb-8">Rails + Next.js 連携テスト</h1>
      <div className="bg-gray-100 p-6 rounded-lg">
        <h2 className="text-xl mb-4">Railsからのデータ:</h2>
        {messages.length > 0 ? (
          messages.map((m) => (
            <p key={m.id} className="text-green-600 font-mono text-lg">
              {m.content}
            </p>
          ))
        ) : (
          <p>データを読み込み中...</p>
        )}
      </div>
    </main>
  );
}
