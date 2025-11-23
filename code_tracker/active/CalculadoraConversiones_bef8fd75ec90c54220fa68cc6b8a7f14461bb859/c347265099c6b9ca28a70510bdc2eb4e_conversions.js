³export const conversionFactors = {
  // Longitud
  length: {
    cm: 1,
    m: 100,
    km: 100000,
    inch: 2.54,
    yard: 91.44,
    foot: 30.48
  },
  // Volumen
  volume: {
    ml: 1,
    l: 1000,
    gallon: 3785.41
  }
};

export const convertUnits = (value, fromUnit, toUnit, type) => {
  const factors = conversionFactors[type];
  if (!factors || !factors[fromUnit] || !factors[toUnit]) {
    return value;
  }
  
  // Convertir a la unidad base primero
  const valueInBase = value * factors[fromUnit];
  // Convertir a la unidad destino
  return valueInBase / factors[toUnit];
};

export const getConversionTypes = () => [
  {
    id: 'length',
    name: 'Longitud',
    units: ['cm', 'm', 'km', 'inch', 'foot', 'yard'],
    unitNames: {
      cm: 'CentÃ­metros',
      m: 'Metros',
      km: 'KilÃ³metros',
      inch: 'Pulgadas',
      foot: 'Pies',
      yard: 'Yardas'
    }
  },
  {
    id: 'volume',
    name: 'Volumen',
    units: ['ml', 'l', 'gallon'],
    unitNames: {
      ml: 'Mililitros',
      l: 'Litros',
      gallon: 'Galones'
    }
  }
];

export const formatResult = (value) => {
  if (value === 0) return '0';
  if (Math.abs(value) < 0.0001) return value.toExponential(4);
  if (Math.abs(value) < 0.01) return value.toFixed(6);
  if (Math.abs(value) < 1) return value.toFixed(4);
  if (Math.abs(value) < 1000) return value.toFixed(2);
  return value.toFixed(2);
};³"(bef8fd75ec90c54220fa68cc6b8a7f14461bb8592Sfile:///c:/Users/chayg/Proyecto1.0/CalculadoraConversiones/src/utils/conversions.js::file:///c:/Users/chayg/Proyecto1.0/CalculadoraConversiones