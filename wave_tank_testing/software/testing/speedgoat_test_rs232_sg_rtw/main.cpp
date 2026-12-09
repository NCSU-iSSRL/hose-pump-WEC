/* Main generated for Simulink Real-Time model speedgoat_test_rs232 */
#include <ModelInfo.hpp>
#include <utilities.hpp>
#include "rte_speedgoat_test_rs232_parameters.h"
#include "speedgoat_test_rs232.h"

/* Task wrapper function definitions */
void speedgoat_test_rs232_Task1(void)
{ 
    speedgoat_test_rs232_step0();
} 
void speedgoat_test_rs232_Task2(void)
{ 
    speedgoat_test_rs232_step1();
} 
/* Task descriptors */
slrealtime::TaskInfo task_1( 0u, std::bind(speedgoat_test_rs232_Task1), slrealtime::TaskInfo::PERIODIC, 0.01, 0, 40);
slrealtime::TaskInfo task_2( 1u, std::bind(speedgoat_test_rs232_Task2), slrealtime::TaskInfo::PERIODIC, 1, 0, 39);

/* Executable base address for XCP */
#ifdef __linux__
extern char __executable_start;
static uintptr_t const base_address = reinterpret_cast<uintptr_t>(&__executable_start);
#else
/* Set 0 as placeholder, to be parsed later from /proc filesystem */
static uintptr_t const base_address = 0;
#endif

/* Model descriptor */
slrealtime::ModelInfo speedgoat_test_rs232_Info =
{
    "speedgoat_test_rs232",
    speedgoat_test_rs232_initialize,
    speedgoat_test_rs232_terminate,
    []()->char const*& { return speedgoat_test_rs232_M->errorStatus; },
    []()->unsigned char& { return speedgoat_test_rs232_M->Timing.stopRequestedFlag; },
    { task_1, task_2 },
    slrealtime::getSegmentVector()
};

int main(int argc, char *argv[]) {
    slrealtime::BaseAddress::set(base_address);
    return slrealtime::runModel(argc, argv, speedgoat_test_rs232_Info);
}
