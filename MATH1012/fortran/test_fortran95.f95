program test_f95
    implicit none
    integer, parameter :: dp = selected_real_kind(15, 307)
    real(dp), parameter :: g = 9.81_dp
    real(dp), dimension(5) :: t = (/ 0.0_dp, 0.5_dp, 1.0_dp, 1.5_dp, 2.0_dp /)
    real(dp), dimension(5) :: d
    integer :: i

    ! Vectorized Fortran 95 array calculation: d = 0.5 * g * t^2
    d = 0.5_dp * g * (t ** 2)

    print *, "========================================="
    print *, " Fortran 95 Cloud Compile Test 1 Successful!"
    print *, "========================================="
    print *, "   Time (s)      Distance (m)"

    do i = 1, size(t)
        print '(F10.2, F16.4)', t(i), d(i)
    end do

end program test_f95
