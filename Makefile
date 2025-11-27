CXX = clang++
CXXFLAGS = -std=c++11 -Wall -Wextra -g -I./include
LDFLAGS =
LDLIBS =

TARGET = main
# SRCS = main.cpp foo.cpp bar.cpp
SRCS = main.cpp
OBJS = $(SRCS:.cpp=.o)
HDRS = foo.h bar.h

# all:	$(TARGET)	libuv.dll
all:	$(TARGET)

$(TARGET):	$(OBJS)
	$(CXX) $(LDFLAGS) $(OBJS) -o $(TARGET) $(LDLIBS)

%.o:	%.cpp	$(HDRS)
	$(CXX) $(CXXFLAGS) -c $< -o $@

libuv.dll:	.\lib\libuv.dll
	cp .\lib\libuv.dll .\libuv.dll

.PHONY:	clean
clean:
	rm -f $(TARGET).exe $(OBJS)

.PHONY: run
run:	$(TARGET)
	./$(TARGET).exe
