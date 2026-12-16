# Mediator Pattern

Mediator Pattern introduces a central object that manages communication between multiple objects.

Instead of objects communicating directly with each other, they communicate through the Mediator.

#### Real-world example: Airport Control Tower

Imagine multiple aircraft approaching an airport.

Instead of each aircraft coordinating directly with every other aircraft, they communicate through the air traffic control tower.

### Code

```cpp
#include <iostream>
using namespace std;

// Mediator interface
class ChatMediator
{
    public:
        virtual void sendMessage(
            string message,
            class User* sender
        ) = 0;
    
        virtual ~ChatMediator() {}
};

// Colleague
class User
{
    protected:
        string name;
        ChatMediator* mediator;

    public:
        User(string n, ChatMediator* m)
            : name(n), mediator(m) {}

        void send(string message)
        {
            mediator->sendMessage(message, this);
        }

        void receive(string message)
        {
            cout << name << " received: "
                 << message << endl;
        }

        string getName()
        {
            return name;
        }
};

// Concrete Mediator
class ChatRoom : public ChatMediator
{
    private:
        User* users[10];
        int count = 0;

    public:
        void addUser(User* user)
        {
            users[count++] = user;
        }

        void sendMessage(
            string message,
            User* sender
        ) override
        {
            for(int i = 0; i < count; i++)
            {
                if(users[i] != sender)
                {
                    users[i]->receive(
                        sender->getName() + ": " + message
                    );
                }
            }
        }
};

int main()
{
    ChatRoom room;

    User john("John", &room);
    User david("David", &room);
    User alex("Alex", &room);

    room.addUser(&john);
    room.addUser(&david);
    room.addUser(&alex);

    john.send("Hello Everyone!");

    return 0;
}
```

### Output

```text
David received: John: Hello Everyone!
Alex received: John: Hello Everyone!
```

### How does it work?

1. Create a Mediator interface.
2. Create objects that communicate through the Mediator.
3. Register objects with the Mediator.
4. When an object sends a message, the Mediator receives it.
5. Mediator decides which other objects should receive the message.

### When to use:

- Chat applications.
- Air traffic coordination.
- GUI component communication.
- Workflow management.
- Complex object interactions.

> Remember: Mediator = Centralize communication between objects.

