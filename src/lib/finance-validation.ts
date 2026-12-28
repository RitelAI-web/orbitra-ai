export function parseRupiahAmount(raw: string): number | null {
  const normalized = raw.trim();
  // Accept plain integer rupiah only; reject decimals, exponents, signs and unsafe integers.
  if (!/^(0|[1-9]\d*)$/.test(normalized)) return null;
  const value = Number(normalized);
  return Number.isSafeInteger(value) && value > 0 ? value : null;
}
