import * as esbuild from 'esbuild';
import { solidPlugin } from 'esbuild-plugin-solid';

const options = {
  entryPoints: [
    'app/javascript/application.jsx',
    'app/javascript/donut.js',
    'app/javascript/wave.js',
  ],
  bundle: true,
  sourcemap: true,
  format: 'esm',
  outdir: 'app/assets/builds',
  publicPath: '/assets',
  loader: { '.js': 'jsx' },
  plugins: [solidPlugin()],
};

if (process.argv.includes('--watch')) {
  const ctx = await esbuild.context(options);
  await ctx.watch();
} else {
  await esbuild.build(options);
}
