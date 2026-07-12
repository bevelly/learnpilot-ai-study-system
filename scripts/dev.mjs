import { spawnSync, spawn } from 'node:child_process'
import { dirname, join } from 'node:path'

const isWindows = process.platform === 'win32'
const npmCommand = isWindows ? process.execPath : 'npm'
const npmArgs = isWindows
  ? [
      join(dirname(process.execPath), 'node_modules', 'npm', 'bin', 'npm-cli.js'),
      '--prefix',
      'learnpilot-frontend',
      'run',
      'dev'
    ]
  : ['--prefix', 'learnpilot-frontend', 'run', 'dev']

function runQuiet(command, args) {
  const result = spawnSync(command, args, {
    stdio: ['ignore', 'pipe', 'pipe'],
    encoding: 'utf8',
    shell: false
  })

  if (result.status !== 0) {
    process.stderr.write(`Failed to run: ${command} ${args.join(' ')}\n`)
    if (result.stdout) {
      process.stderr.write(result.stdout)
    }
    if (result.stderr) {
      process.stderr.write(result.stderr)
    }
    process.exit(result.status || 1)
  }
}

function sleep(ms) {
  return new Promise((resolve) => setTimeout(resolve, ms))
}

async function waitForBackend() {
  const url = 'http://127.0.0.1:8080/api/test'
  const deadline = Date.now() + 120_000
  let lastError = ''

  process.stdout.write('Waiting for backend at http://127.0.0.1:8080 ...\n')

  while (Date.now() < deadline) {
    try {
      const response = await fetch(url)

      if (response.ok) {
        process.stdout.write('Backend is ready.\n')
        return
      }

      lastError = `HTTP ${response.status}`
    } catch (error) {
      lastError = error.message
    }

    await sleep(1500)
  }

  process.stderr.write(`Backend did not become ready within 120s: ${lastError}\n`)
  process.stderr.write('Run "docker compose logs backend" for details.\n')
  process.exit(1)
}

runQuiet('docker', ['compose', 'up', '-d', '--build', 'redis', 'mysql', 'backend'])
spawnSync('docker', ['compose', 'stop', 'frontend'], {
  stdio: 'ignore',
  shell: false
})

await waitForBackend()

const vite = spawn(npmCommand, npmArgs, {
  stdio: 'inherit',
  shell: false
})

vite.on('error', (error) => {
  process.stderr.write(`Failed to start frontend dev server: ${error.message}\n`)
  process.exit(1)
})

vite.on('exit', (code) => {
  process.exit(code ?? 0)
})
