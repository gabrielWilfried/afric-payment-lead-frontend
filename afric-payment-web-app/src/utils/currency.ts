export function formatCurrency(amount: number, currency: string = 'XAF'): string {
    const formatter = new Intl.NumberFormat('fr-FR', {
      style: 'decimal',
      minimumFractionDigits: 0,
      maximumFractionDigits: 0,
    })
    
    return `${formatter.format(amount)} ${currency}`
  }
  
  export function formatAmount(amount: number): string {
    return new Intl.NumberFormat('fr-FR').format(amount)
  }