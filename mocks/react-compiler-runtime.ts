import React from 'react';
export function c(size: number) {
  const [cache] = React.useState(() => new Array(size));
  return cache;
}
