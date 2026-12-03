#include <iostream>
#include <math.h>

    double f(double x)
{
    return x * x * x - 2 * x * x - 4;
}

double midpoint(double l, double r)
{
    return l+(r-l)/2;
}
double bisection(double l, double r, double eps)
{
    int iterations=0;
    double res = midpoint(l, r);
    while (fabs(f(res)) > eps && iterations < 1e6)
    {
        iterations++;
        if (f(l)*f(res) < 0)
        {
            r = res;
        }
        else
        {
            l = res;
        }
            res = midpoint(l, r);

    }
    return res;
}
int main()
{
    int l = 2, r = 3;
    double eps = 1e-4;
    double root_x = bisection(l, r, eps);

    printf("root occurs at x = %.6f\n", root_x);
    printf("root value f(x) = %.6f\n", f(root_x));
}