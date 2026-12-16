# Chain of Responsibility Pattern

Chain of Responsibility Pattern passes a request through a sequence of handler objects until one of them handles the request.

The sender doesn't need to know which handler will process the request.

#### Real-world example: Leave Approval System

Imagine an employee requests leave.

The request passes through different approval levels:
- Team Leader
- Manager
- Director

Each person can approve the request or forward it to the next person.

### Code

```cpp
#include <iostream>
using namespace std;

// Base Handler
class Approver
{
    protected:
        Approver* next;
    
    public:
        Approver()
        {
            next = nullptr;
        }
    
        void setNext(Approver* handler)
        {
            next = handler;
        }
    
        virtual void approve(int days) = 0;
    
        virtual ~Approver() {}
};

// Team Leader
class TeamLeader : public Approver
{
    public:
        void approve(int days) override
        {
            if(days <= 2)
            {
                cout << "Team Leader Approved Leave" << endl;
            }
            else if(next)
            {
                next->approve(days);
            }
        }
};

// Manager
class Manager : public Approver
{
    public:
        void approve(int days) override
        {
            if(days <= 5)
            {
                cout << "Manager Approved Leave" << endl;
            }
            else if(next)
            {
                next->approve(days);
            }
            else
            {
                cout << "Leave Rejected" << endl;
            }
        }
};

// Director
class Director : public Approver
{
    public:
        void approve(int days) override
        {
            if(days <= 10)
            {
                cout << "Director Approved Leave" << endl;
            }
            else
            {
                cout << "Leave Rejected" << endl;
            }
        }
};

int main()
{
    TeamLeader teamLeader;
    Manager manager;
    Director director;

    teamLeader.setNext(&manager);
    manager.setNext(&director);

    teamLeader.approve(7);

    return 0;
}
```

### Output

```text
Director Approved Leave
```

### How does it work?

1. Create a common Handler interface.
2. Create multiple concrete handlers.
3. Connect handlers into a chain.
4. Send the request to the first handler.
5. Each handler either processes the request or forwards it.

### When to use:

- Approval workflows.
- Logging systems.
- HTTP request processing.
- Exception handling.
- Authentication pipelines.

> Remember: Chain of Responsibility = Pass a request from one handler to another.

