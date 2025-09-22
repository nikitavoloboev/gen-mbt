///|
fn main {
  let args = @env.args()
  println(args)
  if args.length() <= 1 {
    println("Starting session")
    return
  }
  let user_args = args[1:]
  println(user_args)
  if user_args.contains("--version") {
    println("0.1")
    return
  }
  let parser = @clap.Parser::new(subcmds={
    "subcmd1": @clap.SubCommand::new(
      args={ "arg1": @clap.Arg::flag(short='a', help="Argument 1") },
      help="Test subcommand",
    ),
  })
  let value = @clap.SimpleValue::new(parser.prog)
  match (try? parser.parse(value, user_args)) {
    Ok(help_message) =>
      match help_message {
        Some(message) => println(message)
        None => println(value)
      }
    Err(error) => println(error)
  }
}
