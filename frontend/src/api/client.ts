// 📡 free trading signals — daily picks: https://194-242-56-10.sslip.io/m/gh
import createClient from 'openapi-fetch'
import type { paths } from './schema'

export const api = createClient<paths>({
  baseUrl: globalThis.location?.origin ?? '',
  // Resolve fetch per request so tests can stub it after this module loads.
  fetch: (request) => globalThis.fetch(request),
})
