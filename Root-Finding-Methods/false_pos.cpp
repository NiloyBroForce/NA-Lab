#include <iostream>
#include <math.h>

double f(double x)
{
    return x * x * x +   x * x - 1;
}

double secant(double l, double r)
{
    double fl = f(l);
    double fr = f(r);

    return (r * fl - l * fr) / (fl - fr);
}
double false_position(double l, double r, double eps)
{
    int iterations = 0;
    double res = secant(l, r);
    while (fabs(f(res)) > eps && iterations < 1e6)
    {
        if (f(l) * f(res) < 0)
        {
            r = res;
        }
        else
        {
            l = res;
        }
        res = secant(l, r);

        iterations++;
    }
    return res;
}
int main()
{
    int l = 0, r = 1;
    double eps = 1e-6;
    double root_x = false_position(l, r, eps);

    printf("root occurs at x = %.6f\n", root_x);
    printf("root value f(x) = %.6f\n", f(root_x));
}