import "@testing-library/jest-dom";

// CRA 4's Jest environment does not expose the browser microtask API.
if (typeof global.queueMicrotask !== "function") {
  global.queueMicrotask = (callback) => Promise.resolve().then(callback);
}
