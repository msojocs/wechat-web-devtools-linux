
const args = process.argv.slice(2);
const { exit } = require("process");
const config = require("../conf/config.json");


// 16.17.0后可以使用util.parseArgs，目前是16.11.0
const options = {
    '--arch': {
        type: 'string',
    },
    '--get-arch': {
        type: 'boolean',
    },
    '--get-electron-url': {
        type: 'boolean',
    },
    '--get-electron-version': {
        type: 'boolean',
    },
    '--get-node-version': {
        type: 'boolean',
    },
    '--get-compiler-prefix': {
        type: 'boolean',
    },
    '--get-compiler-version': {
        type: 'boolean',
    },
    '--get-devtools-url': {
        type: 'boolean',
    },
    '--get-devtools-version': {
        type: 'boolean',
    },
    '--get-skyline-url': {
        type: 'boolean',
    },
    '--get-skyline-version': {
        type: 'boolean',
    },
}
const configArg = {
    arch: process.arch,
}
for (let i = 0; i < args.length; i++) {
    if (options[args[i]]) {
        if (options[args[i]].type === 'string') {
            i++;
            if (i < args.length) {
                if (args[i - 1] === '--arch') {
                    if (args[i] === 'x64' || args[i] === 'loongarch64' || args[i] === 'arm64') {
                        configArg.arch = args[i];
                    } else {
                        console.error(`Invalid value for option --arch: ${args[i]}`);
                        exit(1);
                    }
                }
            } else {
                console.error(`Missing value for option: ${args[i - 1]}`);
                exit(1);
            }
        } else if (options[args[i]].type === 'boolean') {
            configArg[args[i].substring(2)] = true;
        }
    }
}

if (configArg['get-arch']) {
    console.log(configArg.arch);
    exit(0);
}

if (configArg['get-electron-url']) {
    console.log(config.electron.urls[configArg.arch].template.replace(/\${version}/g, config.electron.urls[configArg.arch].version));
    exit(0);
}

if (configArg['get-electron-version']) {
    console.log(config.electron.urls[configArg.arch].version);
    exit(0);
}

if (configArg['get-node-version']) {
    // 原生模块的目标 ABI 版本，与执行构建脚本的环境 Node.js 版本无关。
    console.log(config.node.versions[configArg.arch]);
    exit(0);
}

if (configArg['get-compiler-prefix']) {
    console.log(config.compiler.template.replace(/\${version}/g, config.compiler.version));
    exit(0);
}

if (configArg['get-compiler-version']) {
    console.log(config.compiler.version);
    exit(0);
}

if (configArg['get-devtools-url']) {
    console.log(config.devtools.template.replace(/\${version}/g, config.devtools.version));
    exit(0);
}

if (configArg['get-devtools-version']) {
    console.log(config.devtools.version);
    exit(0);
}

if (configArg['get-skyline-url']) {
    const skyline = config.skyline || {};
    const template = skyline.urls && skyline.urls[configArg.arch];
    if (template) {
        console.log(template.replace(/\${version}/g, skyline.version));
    }
    exit(0);
}

if (configArg['get-skyline-version']) {
    console.log(config.skyline.version);
    exit(0);
}
