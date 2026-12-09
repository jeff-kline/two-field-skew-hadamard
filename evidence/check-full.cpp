#include <bit>
#include <cstdint>
#include <exception>
#include <fstream>
#include <iostream>
#include <stdexcept>
#include <string>
#include <vector>

struct Matrix {
    int order;
    std::vector<std::int8_t> entries;

    explicit Matrix(int n) : order(n), entries(n * n) {}

    std::int8_t& operator()(int row, int col) {
        return entries[row * order + col];
    }

    int operator()(int row, int col) const {
        return entries[row * order + col];
    }
};

// For the four primes used here, 2 is primitive. Infinity is encoded by prime.
std::vector<int> field_points(int prime) {
    std::vector<int> points(prime + 1);
    int value = 1;
    for (int index = 1; index < prime; ++index) {
        if (index > 1 && value == 1) {
            throw std::runtime_error("2 is not primitive modulo " + std::to_string(prime));
        }
        points[index] = value;
        value = 2 * value % prime;
    }
    if (value != 1) {
        throw std::runtime_error("powers of 2 do not close modulo " + std::to_string(prime));
    }
    points[prime] = prime;
    return points;
}

Matrix materialize(int p, int q) {
    const auto outer_points = field_points(p);
    const auto inner_points = field_points(q);
    std::vector<int> phase(p);
    std::vector<int> eta(q);
    std::vector<int> inner_index(q + 1);
    for (int i = 1; i < p; ++i) {
        phase[outer_points[i]] = (i - 1) % 4;
    }
    for (int i = 1; i < q; ++i) {
        eta[inner_points[i]] = 1 - 2 * ((i - 1) % 2);
    }
    for (int i = 0; i <= q; ++i) {
        inner_index[inner_points[i]] = i;
    }

    Matrix a(q + 1), ra(q + 1), cra(q + 1);
    for (int i = 0; i <= q; ++i) {
        const int x = inner_points[i];
        // R sends x to -x with scalar -1 and fixes infinity with scalar 1.
        const int r_image = x == q ? q : (q - x) % q;
        const int r_sign = x == q ? 1 : eta[q - 1];
        // CR interchanges projective coordinates. It swaps zero and infinity
        // with scalar 1 and sends nonzero x to 1/x with scalar x.
        int cr_image = x == 0 ? q : 0;
        int cr_sign = 1;
        if (x != 0 && x != q) {
            const int inverse_exponent = ((q - 1) - (i - 1)) % (q - 1);
            cr_image = inner_points[1 + inverse_exponent];
            cr_sign = eta[x];
        }

        // The finite determinant is x-y. It is -1 in the last column and
        // +1 in the last row, with the diagonal supplied by I.
        for (int j = 0; j <= q; ++j) {
            const int y = inner_points[j];
            int entry = 1;
            if (x != y && x != q) {
                entry = y == q ? -1 : eta[(x - y + q) % q];
            }
            a(i, j) = entry;
            ra(inner_index[r_image], j) = r_sign * entry;
            cra(inner_index[cr_image], j) = cr_sign * entry;
        }
    }

    Matrix h((p + 1) * (q + 1));
    for (int i = 0; i <= p; ++i) {
        for (int j = 0; j <= p; ++j) {
            const Matrix* block = &a;
            int sign = 1;
            if (i != j) {
                // The infinity row has phase 0 and the infinity column phase 2.
                const int difference = (outer_points[i] - outer_points[j] + p) % p;
                const int k = i == p ? 0 : j == p ? 2 : phase[difference];
                block = k % 2 == 0 ? &ra : &cra;
                sign = k < 2 ? 1 : -1;
            }
            for (int r = 0; r <= q; ++r) {
                for (int c = 0; c <= q; ++c) {
                    h(i * (q + 1) + r, j * (q + 1) + c) = sign * (*block)(r, c);
                }
            }
        }
    }
    return h;
}

void verify(const Matrix& h, bool dense_control) {
    const int n = h.order;
    const int words_per_row = (n + 63) / 64;
    std::vector<std::uint64_t> packed(n * words_per_row);
    for (int i = 0; i < n; ++i) {
        for (int j = 0; j < n; ++j) {
            const int value = h(i, j);
            if (value != 1 && value != -1) {
                throw std::runtime_error("non-sign entry at " + std::to_string(i) + ", "
                                         + std::to_string(j));
            }
            if (value + h(j, i) != (i == j ? 2 : 0)) {
                throw std::runtime_error("skew identity failed at " + std::to_string(i) + ", "
                                         + std::to_string(j));
            }
            if (value == -1) {
                packed[i * words_per_row + j / 64] |= std::uint64_t{1} << (j % 64);
            }
        }
    }

    // A bit in the XOR indicates differing signs. Zero padding contributes
    // no differences. Gram symmetry lets us check one triangle and the diagonal.
    for (int i = 0; i < n; ++i) {
        const auto* row_i = packed.data() + i * words_per_row;
        for (int j = 0; j <= i; ++j) {
            const auto* row_j = packed.data() + j * words_per_row;
            int differences = 0;
            for (int word = 0; word < words_per_row; ++word) {
                differences += std::popcount(row_i[word] ^ row_j[word]);
            }
            const int dot = n - 2 * differences;
            if (dense_control) {
                int dense_dot = 0;
                for (int k = 0; k < n; ++k) {
                    dense_dot += h(i, k) * h(j, k);
                }
                if (dot != dense_dot) {
                    throw std::runtime_error("packed and dense dot products disagree at "
                                             + std::to_string(i) + ", " + std::to_string(j));
                }
            }
            if (dot != (i == j ? n : 0)) {
                throw std::runtime_error("Gram identity failed at " + std::to_string(i) + ", "
                                         + std::to_string(j) + " with dot product " + std::to_string(dot));
            }
        }
    }
    std::cout << "Order " << n << ": " << n * n << " sign and skew entries, "
              << n * (n + 1) / 2 << " Gram entries (one triangle including the diagonal) PASS";
    if (dense_control) {
        std::cout << "; dense reference agrees";
    }
    std::cout << '\n';
}

Matrix read_seed(int n) {
    std::ifstream input("evidence/seed-" + std::to_string(n) + ".txt");
    Matrix phase(n);
    std::string row;
    for (int i = 0; i < n; ++i) {
        if (!(input >> row) || static_cast<int>(row.size()) != n) {
            throw std::runtime_error("missing or truncated conference seed");
        }
        for (int j = 0; j < n; ++j) {
            char k = row[j];
            if (i == j ? k != '.' : (k < '0' || k > '3')) {
                throw std::runtime_error("invalid seed phase");
            }
            phase(i, j) = i == j ? -1 : k - '0';
        }
    }
    if (input >> row) throw std::runtime_error("extra seed data");
    for (int i = 0; i < n; ++i) {
        for (int j = 0; j < i; ++j) {
            if (phase(i, j) != (phase(j, i) + 2) % 4) {
                throw std::runtime_error("seed is not skew-symmetric");
            }
            int counts[4] = {};
            for (int k = 0; k < n; ++k) {
                if (k != i && k != j) ++counts[(4 + phase(i, k) - phase(j, k)) % 4];
            }
            if (counts[0] != counts[2] || counts[1] != counts[3]) {
                throw std::runtime_error("seed Gram identity failed");
            }
        }
    }
    return phase;
}

Matrix read_block(std::istream& input, int m) {
    Matrix block(m);
    std::string row;
    for (int i = 0; i < m; ++i) {
        if (!(input >> row) || static_cast<int>(row.size()) != m) {
            throw std::runtime_error("missing or truncated Paley block");
        }
        for (int j = 0; j < m; ++j) {
            if (row[j] != '+' && row[j] != '-') throw std::runtime_error("invalid block entry");
            block(i, j) = row[j] == '+' ? 1 : -1;
        }
    }
    return block;
}

void verify_seed_order(std::istream& input, int n, int q) {
    int field_size;
    if (!(input >> field_size) || field_size != q) throw std::runtime_error("wrong field");
    const Matrix phase = read_seed(n);
    const int m = q + 1;
    const Matrix a = read_block(input, m);
    const Matrix s = read_block(input, m);
    const Matrix t = read_block(input, m);
    Matrix h(n * m);
    for (int i = 0; i < n; ++i) {
        for (int j = 0; j < n; ++j) {
            const int k = phase(i, j);
            const Matrix& block = k == -1 ? a : (k % 2 == 0 ? s : t);
            const int sign = k >= 2 ? -1 : 1;
            for (int r = 0; r < m; ++r) {
                for (int c = 0; c < m; ++c) h(i*m+r, j*m+c) = sign * block(r, c);
            }
        }
    }
    verify(h, false);
}

int main() {

    try {
        verify(materialize(5, 3), true);
        verify(materialize(173, 19), false);
        std::ifstream input("build/seed-blocks.txt");
        verify_seed_order(input, 10, 243);
        verify_seed_order(input, 10, 523);
        verify_seed_order(input, 26, 211);
        verify_seed_order(input, 46, 131);
        verify_seed_order(input, 10, 691);
        verify_seed_order(input, 46, 163);
        verify_seed_order(input, 38, 523);
        std::string extra;
        if (input >> extra) throw std::runtime_error("unexpected trailing block data");
    } catch (const std::exception& error) {
        std::cerr << "Full verification failed: " << error.what() << '\n';
        return 1;
    }
    return 0;
}
