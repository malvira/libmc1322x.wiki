Development to reduce RAM usage
-------------------------------

Here is some ram usage information from the nvm_read program:

```
12272 nvm_read
10224 nvm_read without rom calls (2048 bytes)
8060  nmv_read without printf (2164)
3036  without uart_init (and all the uart related buffers etc.) (5024 bytes)
```

### Eliminating or minimizing ROM_VARS space

There is currently a 1.7kB space reserved for the `rom_vars`. This area of RAM is allowed to be used by the various routines in the ROM. The space is reserved in the [start.S](https://github.com/malvira/libmc1322x/blob/master/src/start.S):

```
.org 0x120
ROM_var_start: .word 0
.org 0x7ff
ROM_var_end: .word 0
#endif /*USE_ROM_VARS*/
```
Currently, the only critical functions performed by ROM calls are the nvm_* routines and there isn't a particular reason why these have to be ROM calls. `get_lqi` in maca.c is also a ROM call.

There are two approaches here:

* Isolate the RAM locations necessary for the ROM calls used and only reserve them.
* Re-implement the rom calls.

Neither option is particularly difficult. The largest RAM gains would probably come from isolating the rom_vars currently used (unless the ROM code is doing something bad like allocating big buffers).


### Upgrading to the latest GCC

Experiments have shown that the newer versions of GCC might lead to 4 kB or so less ram on a full build of Contiki. New versions of GCC now use AAPCS ABI which is incompatible with the code in the ROM. The fixes are:

* Re-implement the ROM calls (and not use them)
* Wrap the rom calls in a stub that allows them to be used with the new GCC)



