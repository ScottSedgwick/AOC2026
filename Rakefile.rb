desc "Build"
task :build do
  sh('cabal build --enable-tests')
end

desc "Test"
task :test do
  sh('cabal test --test-show-details=direct')
end

desc "Run"
task :run do
  sh('cabal run')
end
