///@func relerp(x0, x1, v, y0, y1)
///@arg {Real} x0 The old range's left bound.
///@arg {Real} x1 The old range's right bound.
///@arg {Real} v The value to re-interpolate.
///@arg {Real} y0 Thenew range's left bound.
///@arg {Real} y1 The new range's right bound.
///@returns Real
///@description Return the equivalent of v on an old range of [x0, x1], on a new range of [y0, y1].
function relerp(x0, x1, v, y0, y1) {
    return y0+(y1-y0)*(v-x0)/(x1-x0);
}