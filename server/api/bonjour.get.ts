import { saluer } from "../utils/saluer"

export default defineEventHandler((event) => {
  const nom = getQuery(event).nom as string | undefined
  return { message: saluer(nom) }
})