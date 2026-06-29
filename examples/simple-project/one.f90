module one
  contains
  ! use false_mod !
  ! use fake_module !
  subroutine add_one(x)
    integer, intent(in) :: x
    x = x + 1
  end subroutine add_one
end module one
