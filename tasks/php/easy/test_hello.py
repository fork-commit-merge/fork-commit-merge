import os
import subprocess

# Regression test for issue #9045: hello.php must print "Hello, PHP!" to the console.
here = os.path.dirname(os.path.abspath(__file__))
out = subprocess.run(
    ['php', os.path.join(here, 'hello.php')], capture_output=True, text=True
).stdout
assert out == 'Hello, PHP!\n', repr(out)
print('OK: output matches')
