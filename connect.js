const db=window.supabase.createClient('https://glzgiowpynipspdwcory.supabase.co','sb_publishable_JE8NU2Ukakp2TXcj_c0YZw_jqYQ6CKy');
async function rpc(n,a={}){const {data,error}=await db.rpc(n,a);if(error)throw Error(error.message);return data}
