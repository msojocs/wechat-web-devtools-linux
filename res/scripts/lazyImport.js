/* patch wechat devtools begin */
// Shadow Proxy only inside licia/lazyImport.js.
const Proxy = (() => {
    const NativeProxy = globalThis.Proxy;
    try {
        return new NativeProxy(NativeProxy, {
            construct(constructor, [target, handler]) {
                const getDescriptor = handler?.getOwnPropertyDescriptor;
                if (typeof target === "function" && typeof getDescriptor === "function") {
                    handler.getOwnPropertyDescriptor = function (target, key) {
                        const descriptor = getDescriptor.call(this, target, key);
                        // New V8 function targets do not own arguments or caller.
                        if ((key === "arguments" || key === "caller") && descriptor?.configurable === false) {
                            return Reflect.getOwnPropertyDescriptor(target, key);
                        }
                        return descriptor;
                    };
                }
                return new constructor(target, handler);
            },
        });
    } catch (error) {
        process.stderr.write(`lazyImport patch: ${error.stack}\n`);
        return NativeProxy;
    }
})();
/* patch wechat devtools end */
