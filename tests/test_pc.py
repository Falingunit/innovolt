import cocotb
from cocotb.triggers import Timer


def alu(opcode, a, b, y):
    return opcode | (a << 4) | (b << 15) | (y << 26)

def jump(address):
    return 0b1000 | (address << 4)

def mov(value, destination):
    return 0b1001 | (value << 4) | (destination << 26)


async def tick(dut):
    dut.clk.value = 0
    await Timer(5, unit="ns")

    dut.clk.value = 1
    await Timer(5, unit="ns")


@cocotb.test()
@cocotb.test()
@cocotb.test()
async def test_cpu(dut):
    dut.clk.value = 0

    dut.instructions[0].value = mov(5, 10)
    dut.instructions[1].value = mov(3, 11)
    dut.instructions[2].value = alu(0b0000, 10, 11, 12)
    dut.instructions[3].value = jump(0)

    await Timer(1, unit="ns")

    # MOV
    await tick(dut)
    assert int(dut.memory[10].value) == 5

    # MOV
    await tick(dut)
    assert int(dut.memory[11].value) == 3

    # ADD
    await tick(dut)
    assert int(dut.memory[12].value) == 8

    # JMP
    await tick(dut)
    assert int(dut.current_instruction_address.value) == 0