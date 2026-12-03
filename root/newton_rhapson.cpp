#include <iostream>
#include <cmath>

double f(double x)
{
    return x * x * x - 2 * x * x - 4;
}

double f1(double x)
{
    return 3 * x * x - 4 * x;
}

double newton_step(double x)
{
    double derivative = f1(x);
    if (abs(derivative) < 1e-12)
        return x+1e4;//nudge value
    return x - (f(x) / derivative);
}
double newton_rhapson(double x, double eps)
{
    int iterations = 0;
    double res = x;
    while (fabs(f(res)) > eps && iterations < 1e6)
    {
        res = newton_step(res);
        iterations++;
    }
    return res;
}
int main()
{
    int l = 1, r = 3;
    double mid = (l + r) / 2;
    double eps = 1e-6;
    double root_x = newton_rhapson(mid, eps);

    printf("root occurs at x = %.6f\n", root_x);
    printf("root value f(x) = %.9f\n", f(root_x));
}