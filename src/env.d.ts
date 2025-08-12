// src/env.d.ts
interface ImportMetaEnv {
  readonly VITE_API_URL: string;
  // 可以添加其他需要的环境变量
}

interface ImportMeta {
  readonly env: ImportMetaEnv;
}