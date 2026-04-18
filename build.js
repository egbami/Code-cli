import fs from 'fs';

async function build() {
  const result = await Bun.build({
    entrypoints: ['./src/entrypoints/cli.tsx'],
    outdir: './dist',
    target: 'bun',
    define: {
      'MACRO.VERSION': '"1.0.0-caleb"',
      'MACRO.PACKAGE_URL': '"caleb-code-cli"',
      'MACRO.NATIVE_PACKAGE_URL': '"caleb-code-cli"',
      'MACRO.VERSION_CHANGELOG': '""',
      'feature': '(() => false)'
    }
  });

  if (!result.success) {
    console.error("Build failed:", result.logs);
    process.exit(1);
  }

  // Prepend globals just in case define missed any dynamic access
  const cliPath = './dist/cli.js';
  const content = fs.readFileSync(cliPath, 'utf8');
  const inject = `
    globalThis.MACRO = {
      VERSION: "1.0.0-caleb",
      PACKAGE_URL: "caleb-code-cli",
      NATIVE_PACKAGE_URL: "caleb-code-cli",
      VERSION_CHANGELOG: ""
    }
  `;
  fs.writeFileSync(cliPath, inject + '\n' + content);
  console.log("Build successful!");
}

build();
