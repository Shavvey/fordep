module two
  use one
  contains
  subroutine add_two(x)
    x = add_one(x) 
    x = add_one(x)
  end subroutine add_two
end module two
