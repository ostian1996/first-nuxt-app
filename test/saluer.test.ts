import { describe, expect, it } from 'vitest'
import { saluer } from '../server/utils/saluer'

describe('saluer', () => {
  it('salue la personne par son nom', () => {
    expect(saluer('Ostian')).toBe('Bonjour Ostian')
  })
  it('dit inconnu quand il n y a pas de nom', () => {
    expect(saluer()).toBe('Bonjour inconnu')
  })
  it('ignore les espaces autour du nom', () => {
    expect(saluer('  Ostian  ')).toBe('Bonjour Ostian')
  })
})