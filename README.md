# B-tree

Implementing a B-tree in Ruby so I can understand the data structure. This is just for fun; it's not meant to be performant.

# Test and Lint

```
docker build . -t btree

docker run -it -v .:/app btree ruby test.rb
docker run -it -v .:/app btree bundle exec rubocop
```
