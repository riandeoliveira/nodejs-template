import { z } from "zod";

const envSchema = z.object({
  NODE_ENV: z
    .enum(["development", "production", "test"])
    .default("development"),

  // Add your variables here, e.g.:
  // PORT: z.coerce.number().default(3000),
  // DATABASE_URL: z.string().url(),
});

const parsed = envSchema.safeParse(process.env);

if (!parsed.success) {
  console.error(
    "❌ Invalid environment variables:\n",
    z.prettifyError(parsed.error),
  );

  process.exit(1);
}

export const env = parsed.data;

export type Env = typeof env;
