import { useState, useEffect } from 'react'

/**
 * Hook personalizado para detectar media queries
 * Similar a useMediaQuery de React Responsive
 * 
 * @param {string} query - Media query string (ej: '(max-width: 1023px)')
 * @returns {boolean} True si la query coincide
 */
export const useMediaQuery = (query) => {
  const [matches, setMatches] = useState(() => {
    if (typeof window !== 'undefined') {
      return window.matchMedia(query).matches
    }
    return false
  })

  useEffect(() => {
    if (typeof window === 'undefined') return

    const media = window.matchMedia(query)
    
    // Set initial value
    setMatches(media.matches)

    // Listener for changes
    const listener = (e) => {
      setMatches(e.matches)
    }

    media.addEventListener('change', listener)
    
    return () => media.removeEventListener('change', listener)
  }, [query])

  return matches
}

/**
 * Hook específico para detectar mobile
 * @returns {boolean} True si es mobile (< 1024px)
 */
export const useIsMobile = () => {
  return useMediaQuery('(max-width: 1023px)')
}

/**
 * Hook específico para detectar tablet
 * @returns {boolean} True si es tablet (768px - 1023px)
 */
export const useIsTablet = () => {
  return useMediaQuery('(min-width: 768px) and (max-width: 1023px)')
}

/**
 * Hook específico para detectar desktop
 * @returns {boolean} True si es desktop (>= 1024px)
 */
export const useIsDesktop = () => {
  return useMediaQuery('(min-width: 1024px)')
}
