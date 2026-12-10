///@func unlerp(x0, x1, v)
///@arg {Real} x0 The range's 0-side bound.
///@arg {Real} x1 The range's 1-side bound.
///@arg {Real} v The value to back-interpolate.
///@returns Real
///@description Return the interpolating value t such that lerp(x0, x1, t) would give v.
function unlerp(x0, x1, v) {
    return (v-x0)/(x1-x0);
}