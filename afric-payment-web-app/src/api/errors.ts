import type { AxiosError } from 'axios'

export type NormalizedError = {
  code?: string | number
  httpStatus?: number
  message: string
  details?: unknown
}

export function normalizeError(err: unknown): NormalizedError {
  // Axios error
  const ax = err as AxiosError<any>
  if (ax && ax.isAxiosError) {
    const status = ax.response?.status
    const data = ax.response?.data as any
    const message = data?.message || ax.message || 'Une erreur est survenue.'
    return {
      code: data?.code || status,
      httpStatus: status,
      message,
      details: data,
    }
  }
  // Generic error
  if (err instanceof Error) {
    return { message: err.message }
  }
  return { message: 'Une erreur inconnue est survenue.' }
}


