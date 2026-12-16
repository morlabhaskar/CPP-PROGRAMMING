# Object Pool Pattern

Object Pool maintains a collection of reusable objects. Instead of creating and destroying objects repeatedly, it reuses existing objects.

#### Real-world example: Swimming Pool

Imagine a swimming facility with a limited number of swimming accessories.

When someone needs an accessory:
1. Take an available one.
2. Use it.
3. Return it after use.
4. Another person can reuse it.

Object Pool follows a similar concept for software objects.

### Code 
```cpp
#include <iostream>
#include <vector>
#include <memory>
using namespace std;

class Worker
{
    public:
        int id;
        Worker(int i) : id(i)
        {
            cout << "Worker " << id << " Created" << endl;
        }
        void execute()
        {
            cout << "Worker " << id << " Executing Task" << endl;
        }
};

class WorkerPool
{
    private:
        vector<unique_ptr<Worker>> workers;
        vector<bool> available;
    public:
        WorkerPool(int size)
        {
            for(int i = 0; i < size; i++)
            {
                workers.push_back(make_unique<Worker>(i));
                available.push_back(true);
            }
        }
        Worker* acquire()
        {
            for(int i = 0; i < workers.size(); i++)
            {
                if(available[i])
                {
                    available[i] = false;
                    return workers[i].get();
                }
            }
            cout << "No Worker Available" << endl;
            return nullptr;
        }

        void release(Worker* worker)
        {
            for(int i = 0; i < workers.size(); i++)
            {
                if(workers[i].get() == worker && !available[i])
                {
                    available[i] = true;
                    cout << "Worker " << i << " Released" << endl;
                    return;
                }
            }
        }
};

int main()
{
    WorkerPool pool(2);

    Worker* w1 = pool.acquire();
    Worker* w2 = pool.acquire();

    if(w1)
        w1->execute();

    if(w2)
        w2->execute();

    // Return worker to pool
    pool.release(w1);

    // Reuse previously released worker
    Worker* w3 = pool.acquire();

    if(w3)
        w3->execute();

    pool.release(w2);
    pool.release(w3);

    return 0;
}
```

### Output
```text
Worker 0 Created
Worker 1 Created
Worker 0 Executing Task
Worker 1 Executing Task
Worker 0 Released
Worker 0 Executing Task
Worker 1 Released
Worker 0 Released
```

#### How does it work?

1. Create a fixed number of objects.
2. Store them in a collection.
3. acquire() returns an available object.
4. release() returns an object to the collection.
5. Objects are reused instead of recreated.

#### When to use:

- Database connection pooling.
- Thread pools.
- Network connection pooling.
- Memory buffer pools.
- Frequently reused resources.

## Comparison of all six patterns

| # | Design Pattern | Main Purpose | Real-world Example |
| :- | :--- | :--- | :--- |
| **1** | **Singleton** | 	One instance | Database Manager |
| **2** | **Factory**  | Create different objects | Vehicle Factory |
| **3** | **Abstract Factory** | Create related object families | Furniture Factory |
| **4** | **Builder** | Construct step by step | Computer Assembly |
| **5** | **Prototype** | Clone existing objects | Document Cloning |
| **6** | **Object Pool** | Reuse existing objects | Swimming Pool |