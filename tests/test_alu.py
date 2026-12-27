import cocotb
from cocotb.triggers import Timer


def expected_result(opcode, a, b):
    match opcode:
        case 0b0000:
            return (a + b) & 0xF
        case 0b0001:
            return (a - b) & 0xF
        case 0b0010:
            return a & b
        case 0b0011:
            return a | b
        case 0b0100:
            return a ^ b
        case 0b0101:
            carry = (a + b) >> 4
            return (a + b + carry) & 0xF
        case 0b0110:
            return (a << (b & 0b11)) & 0xF
        case 0b0111:
            return a >> (b & 0b11)
        case _:
            return 0


@cocotb.test()
async def test_alu(dut):
    for opcode in range(16):
        for a in range(16):
            for b in range(16):

                dut.a.value = a
                dut.b.value = b
                dut.opcode.value = opcode

                await Timer(1, unit="ns")

                expected = expected_result(opcode, a, b)
                actual = dut.y.value

                assert actual.is_resolvable, (
                    f"Undefined result: opcode={opcode:04b}, "
                    f"a={a}, b={b}, y={actual}"
                )

                assert int(actual) == expected, (
                    f"opcode={opcode:04b}, a={a}, b={b}, "
                    f"expected={expected}, got={actual}"
                )