CPP = g++
CPPFLAGS= -O3 -W -Wall -Wunused -Wcast-align -pedantic -pedantic-errors -fstack-protector-all -Wfloat-equal -Wpointer-arith

all: progressbar.o

progressbar.o: progressbar.cpp progressbar.hpp
	$(CPP) $(CFLAGS) $< -o $@ -c

demo: demo.o progressbar.o
	$(CPP) $(CPPFLAGS) $^ -o $@

demo.o: demo.cpp progressbar.hpp
	$(CPP) $(CFLAGS) $< -o $@ -c

clean:
	rm -rf ./*.o demo
