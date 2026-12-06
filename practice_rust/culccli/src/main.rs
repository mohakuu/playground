use anyhow::{bail, ensure, Context, Result};
use clap::Parser;
use std::fs::File;
use std::io::{stdin, BufRead, BufReader};
use std::path::PathBuf;

struct RpnCalculator {
    verbose: bool,
}

impl RpnCalculator {
    fn eval(&self, formula: &str) -> Result<i32> {
        let mut tokens = formula.split_whitespace().rev().collect::<Vec<_>>();
        let mut stack = Vec::new();
        let mut pos = 0;

        while let Some(token) = tokens.pop() {
            pos += 1;
            if let Ok(x) = token.parse::<i32>() {
                stack.push(x);
            } else {
                let y = stack
                    .pop()
                    .with_context(|| format!("invalid syntax at {}", pos))?;
                let x = stack
                    .pop()
                    .with_context(|| format!("invalid syntax at {}", pos))?;

                let result = match token {
                    "+" => x.checked_add(y),
                    "-" => x.checked_sub(y),
                    "*" => x.checked_mul(y),
                    "/" | "%" if y == 0 => bail!("division by zero at {}", pos),
                    "/" => x.checked_div(y),
                    "%" => x.checked_rem(y),
                    _ => bail!("invalid token at {}", pos),
                }
                .with_context(|| format!("integer overflow at {}", pos))?;
                stack.push(result);
            }
            if self.verbose {
                println!("{:?} {:?}", tokens, stack);
            }
        }

        ensure!(stack.len() == 1, "invalid syntax");

        Ok(stack[0])
    }
}

#[derive(Parser, Debug)]
#[clap(
    name = "My RPN program",
    version = "1.0.0",
    author = "holy",
    about = "calculator"
)]
struct Opts {
    /// Set the level of verbosity
    #[clap(short, long)]
    verbose: bool,

    /// Formulas written in RPN
    #[clap(value_name = "FILE", value_parser)]
    formula_file: Option<PathBuf>,
}

fn main() -> Result<()> {
    let opts = Opts::parse();
    if let Some(path) = opts.formula_file {
        let file = File::open(&path).with_context(|| format!("cannot open {}", path.display()))?;
        let reader = BufReader::new(file);
        run(reader, opts.verbose)
    } else {
        let stdin = stdin();
        let reader = stdin.lock();
        run(reader, opts.verbose)
    }
}

fn run<R: BufRead>(reader: R, verbose: bool) -> Result<()> {
    let calc = RpnCalculator { verbose };

    for line in reader.lines() {
        let line = line?;
        match calc.eval(&line) {
            Ok(answer) => println!("{}", answer),
            Err(e) => eprintln!("{}", e),
        }
    }
    Ok(())
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn test_ok() {
        let calc = RpnCalculator { verbose: false };
        assert_eq!(calc.eval("5").unwrap(), 5);
        assert_eq!(calc.eval("50").unwrap(), 50);
        assert_eq!(calc.eval("-50").unwrap(), -50);

        assert_eq!(calc.eval("2 3 +").unwrap(), 5);
        assert_eq!(calc.eval("2 3 *").unwrap(), 6);
        assert_eq!(calc.eval("2 3 -").unwrap(), -1);
        assert_eq!(calc.eval("2 3 /").unwrap(), 0);
        assert_eq!(calc.eval("2 3 %").unwrap(), 2);
    }

    #[test]
    fn test_ng() {
        let calc = RpnCalculator { verbose: false };
        assert!(calc.eval("").is_err());
        assert!(calc.eval("1 1 1 +").is_err());
        assert!(calc.eval("+ 1 1").is_err());
    }

    #[test]
    fn arithmetic_errors_do_not_panic() {
        let calc = RpnCalculator { verbose: false };

        for formula in ["1 0 /", "1 0 %"] {
            assert_eq!(
                calc.eval(formula).unwrap_err().to_string(),
                "division by zero at 3"
            );
        }

        for formula in [
            "2147483647 1 +",
            "-2147483648 1 -",
            "2147483647 2 *",
            "-2147483648 -1 /",
            "-2147483648 -1 %",
        ] {
            assert_eq!(
                calc.eval(formula).unwrap_err().to_string(),
                "integer overflow at 3"
            );
        }
    }
}
