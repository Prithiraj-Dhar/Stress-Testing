
#include <bits/stdc++.h>
using namespace std;

#define int long long

mt19937_64 rng(
    chrono::steady_clock::now().time_since_epoch().count()
);

int gen_random(int l, int r) {
    return uniform_int_distribution<int>(l, r)(rng);
}

int32_t main() {
    ios::sync_with_stdio(false);
    cin.tie(nullptr);

    int n = gen_random(1, 10);

    cout << n << '\n';

    for (int i = 0; i < n; i++) {
        cout << gen_random(1, 100) << " ";
    }

    cout << '\n';

    return 0;
}
