export function saluer(nom?: string) {
  const propre = nom?.trim()
  return `Bonjour ${propre || 'inconnu'}`
}