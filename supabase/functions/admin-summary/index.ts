import { createClient } from 'https://esm.sh/@supabase/supabase-js@2'

const corsHeaders = {
  'Access-Control-Allow-Origin': '*',
  'Access-Control-Allow-Headers': 'authorization, x-client-info, apikey, content-type',
}

Deno.serve(async (req) => {
  if (req.method === 'OPTIONS') {
    return new Response('ok', { headers: corsHeaders })
  }

  const supabaseUrl = Deno.env.get('SUPABASE_URL')!
  const anonKey = Deno.env.get('SUPABASE_ANON_KEY')!
  const serviceRoleKey = Deno.env.get('SUPABASE_SERVICE_ROLE_KEY')!

  const userClient = createClient(supabaseUrl, anonKey, {
    global: { headers: { Authorization: req.headers.get('Authorization') ?? '' } },
  })

  const { data: userData } = await userClient.auth.getUser()
  const userId = userData.user?.id
  if (!userId) {
    return new Response(JSON.stringify({ error: 'Unauthorized' }), {
      status: 401,
      headers: { ...corsHeaders, 'Content-Type': 'application/json' },
    })
  }

  const adminClient = createClient(supabaseUrl, serviceRoleKey)
  const { data: roleRow } = await adminClient.from('users').select('role').eq('id', userId).single()
  if (roleRow?.role !== 'admin') {
    return new Response(JSON.stringify({ error: 'Forbidden' }), {
      status: 403,
      headers: { ...corsHeaders, 'Content-Type': 'application/json' },
    })
  }

  const [users, listings, openReports, featured] = await Promise.all([
    adminClient.from('users').select('id', { count: 'exact', head: true }),
    adminClient.from('listings').select('id', { count: 'exact', head: true }),
    adminClient.from('reports').select('id', { count: 'exact', head: true }).eq('status', 'open'),
    adminClient.from('featured_listings').select('listing_id', { count: 'exact', head: true }),
  ])

  return new Response(
    JSON.stringify({
      total_users: users.count ?? 0,
      total_listings: listings.count ?? 0,
      total_reports_open: openReports.count ?? 0,
      total_featured: featured.count ?? 0,
    }),
    { headers: { ...corsHeaders, 'Content-Type': 'application/json' } },
  )
})
