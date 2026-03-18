CC = gcc
CFLAGS = -Wall -g
LDFLAGS = -lpthread

all: chat_server chat_client

chat_server: chat_server.c
	$(CC) $(CFLAGS) chat_server.c -o chat_server $(LDFLAGS)

chat_client: chat_client.c
	$(CC) $(CFLAGS) chat_client.c -o chat_client $(LDFLAGS)

clean:
	rm -f chat_server chat_client
