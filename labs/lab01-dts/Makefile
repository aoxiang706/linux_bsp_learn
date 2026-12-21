DTC ?= dtc
# broken-example.dts is intentional errors — do not compile
SRC := virt-adc-sensor.dts
DTB := $(SRC:.dts=.dtb)

.PHONY: all clean decompile check

all: $(DTB)
	@echo "Built: $(DTB)"

%.dtb: %.dts
	$(DTC) -I dts -O dtb -o $@ $<

decompile: virt-adc-sensor.dtb
	$(DTC) -I dtb -O dts -o virt-adc-sensor.decompiled.dts virt-adc-sensor.dtb
	@echo "Compare virt-adc-sensor.dts vs .decompiled.dts"

check: all
	@./check-dts.sh

clean:
	rm -f *.dtb *.decompiled.dts