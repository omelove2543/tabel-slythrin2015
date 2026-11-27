// เปลี่ยนค่าทั้งสองเป็นค่าจาก Supabase > Project Settings > API
// ใช้ Publishable key หรือ legacy anon key เท่านั้น ห้ามใช้ service_role key
window.APP_CONFIG = {
  url: "ใส่_SUPABASE_PROJECT_URL",
  key: "ใส่_SUPABASE_PUBLISHABLE_OR_ANON_KEY"
};
