import { createClient } from "@supabase/supabase-js";

// Create a single supabase client for interacting with your database
export const supabase = createClient(
	"https://snahefwazpipwticosmv.supabase.co",
	"sb_publishable_jCdqCSrBnJG3XQJnqxGkHA_iuLrfotZ",
);
