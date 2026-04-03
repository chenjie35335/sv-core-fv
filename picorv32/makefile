formal: ActionChecker.sv
	@sby -f formal.sby

ActionChecker.sv:
	@cd ../ChiRVFormal && \
	 sbt "svcore/runMain svcore.Main -m action -c ../picorv32/config.json -t ../picorv32"
	@rm -f ActionChecker.fir ActionChecker.anno.json

assume:
	@cd ../ChiRVFormal && \
	 sbt "svcore/runMain svcore.Main -m assume -c ../picorv32/config.json -t ../picorv32"
	@rm -f firrtl_black_box_resource_files.f InstAssume.fir InstAssume.anno.json

clean:
	-@rm -f firrtl_black_box_resource_files.f *.fir *.anno.json ActionChecker.sv
	-@rm -rf formal

.PHONY: formal assume clean
