# Observer Pattern

Observer Pattern establishes a one-to-many relationship between objects.

When one object changes its state, all its registered dependent objects are automatically notified.

#### Real-world example: YouTube Notifications

Imagine you subscribe to a YouTube channel.

When the channel uploads a new video, all its subscribers receive notifications.
- YouTube Channel = Subject
- Subscribers = Observers
- New video upload = State change / event

### Code

```cpp
#include <iostream>
#include <vector>
using namespace std;

// Observer interface
class Observer
{
    public:
        virtual void update(string message) = 0;
        virtual ~Observer() {}
};

// Concrete Observer
class Subscriber : public Observer
{
    private:
        string name;

    public:
        Subscriber(string n) : name(n) {}

        void update(string message) override
        {
            cout << name << " received: "
                 << message << endl;
        }
};

// Subject
class Channel
{
    private:
        vector<Observer*> subscribers;

    public:
        void subscribe(Observer* observer)
        {
            subscribers.push_back(observer);
        }

        void uploadVideo(string video)
        {
            cout << "New Video Uploaded: "
                 << video << endl;

            for(Observer* observer : subscribers)
            {
                observer->update(video);
            }
        }
};

int main()
{
    Channel channel;

    Subscriber s1("John");
    Subscriber s2("David");
    Subscriber s3("Alex");

    channel.subscribe(&s1);
    channel.subscribe(&s2);
    channel.subscribe(&s3);

    channel.uploadVideo("C++ Tutorial");

    return 0;
}
```

### Output

```text
New Video Uploaded: C++ Tutorial
John received: C++ Tutorial
David received: C++ Tutorial
Alex received: C++ Tutorial
```

### How does it work?

1. Create an Observer interface.
2. Create multiple Subscriber objects.
3. Register subscribers with the Channel.
4. When a video is uploaded, the Channel notifies all subscribers.
5. Each subscriber independently handles the notification.

### When to use:

- Event notification systems.
- GUI event handling.
- Stock price notifications.
- Publish-subscribe systems.
- Monitoring systems.

> Remember: Observer = Notify multiple objects when something changes.

