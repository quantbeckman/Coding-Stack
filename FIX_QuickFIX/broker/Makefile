CXX ?= g++
CXXFLAGS ?= -O1 -Wall -Wextra
LDLIBS += -lquickfix -pthread

connector: connector.cpp transport.hpp simulator.hpp
	$(CXX) $(CPPFLAGS) $(CXXFLAGS) -std=c++14 -Wno-deprecated connector.cpp $(LDFLAGS) $(LDLIBS) -o $@

.PHONY: demo test clean
demo: connector
	python3 demo.py
test: connector
	python3 -m unittest -v
clean:
	rm -f connector
