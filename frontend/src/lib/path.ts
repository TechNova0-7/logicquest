export const PATH_WIDTH = 320;  // px
export const ROW_HEIGHT = 120;  // px between questions
const AMPLITUDE = 80;           // how far left/right it swings
const WAVE_SPEED = 0.9;         // how fast it swings

// Centre point of the circle at this index
export function getNodePosition(index: number) {
  return {
    x: PATH_WIDTH / 2 + Math.sin(index * WAVE_SPEED) * AMPLITUDE,
    y: index * ROW_HEIGHT + ROW_HEIGHT / 2,
  };
}