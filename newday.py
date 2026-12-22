import argparse
import os
import requests

TEMPLATE = """  .org $8000
  .include "bios.s"

  
reset:
  jsr lcd_init


done:
  print_string part1
  ; TODO: output Part 1 answer

  lda #%11000000 ; Move cursor to start of second line
  jsr lcd_instruction
  
  print_string part2
  ; TODO: output Part 2 answer

  stp


input:
  .incbin "inputs/actual/day{}.txt"
  .byte 0

part1: .string "P1: "
part2: .string "P2: "

  .org $fffc
  .word reset
  .word $0000
"""


def main():
    parser = argparse.ArgumentParser(prog='python newday.py', description='My Advent of Code solution template generator')
    parser.add_argument('day', type=int)
    parser.add_argument('-f', '--force', action='store_true')
    args = parser.parse_args()

    # Create directories if they don't already exist
    os.makedirs('solutions/', exist_ok = True)
    os.makedirs('inputs/test', exist_ok = True)
    os.makedirs('inputs/actual', exist_ok = True)

    day_name = f'day{args.day:02}'
    solution_filename = f'solutions/{day_name}.s'
    test_input_filename = f'inputs/test/{day_name}.txt'
    real_input_filename = f'inputs/actual/{day_name}.txt'

    for filename in [solution_filename, test_input_filename, real_input_filename]:
        if os.path.exists(filename) and not args.force:
            print(f'Error: {filename} already exists. Use --force to overwrite.')
            return

    if not os.path.exists('.session-cookie'):
        print(f'Error: could not find file ".session-cookie". Cannot download input.')
        return

    real_input = get_real_input(args.day)
    
    with open(solution_filename, 'w') as f:   f.write(TEMPLATE.format(f'{args.day:02}'))
    with open(test_input_filename, 'w') as f: f.write('')
    with open(real_input_filename, 'w') as f: f.write(real_input)

    print('Files created!')


def get_real_input(day: int) -> str:
    with open('.session-cookie', 'r') as f:
        session_cookie = f.read().strip()
    r = requests.get(f'https://adventofcode.com/2015/day/{day}/input', cookies = {'session': session_cookie})
    r.raise_for_status()
    return r.text


if __name__ == "__main__":
    main()