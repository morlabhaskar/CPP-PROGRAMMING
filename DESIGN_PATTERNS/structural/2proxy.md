# Proxy Pattern

Proxy Pattern provides a substitute object that controls access to another real object.

The client communicates with the Proxy instead of directly accessing the real object.

#### Real-world example: Security Guard

Imagine an office building.

Before entering the building, visitors must pass through a security guard.

The guard checks their permission before allowing access.

Suppose a user wants to access a restricted file.

The Proxy checks whether the user has permission before accessing the actual file.

### Code

```cpp
#include <iostream>
using namespace std;

// Common interface
class File
{
    public:
        virtual void readFile() = 0;
        virtual ~File() {}
};

// Real object
class RealFile : public File
{
    public:
        void readFile() override
        {
            cout << "Reading File..." << endl;
        }
};

// Proxy
class FileProxy : public File
{
    private:
        RealFile realFile;
        bool permission;

    public:
        FileProxy(bool access)
        {
            permission = access;
        }

        void readFile() override
        {
            if(permission)
            {
                cout << "Access Granted" << endl;
                realFile.readFile();
            }
            else
            {
                cout << "Access Denied" << endl;
            }
        }
};

int main()
{
    File* file1 = new FileProxy(true);
    File* file2 = new FileProxy(false);

    file1->readFile();
    file2->readFile();

    delete file1;
    delete file2;

    return 0;
}
```
### Output

```text
Access Granted
Reading File...
Access Denied
```

### How does it work?

1. Client requests access through the Proxy.
2. Proxy checks the permission.
3. If access is allowed, Proxy calls the real object.
4. Otherwise, access is denied.

### When to use:

- Access control.
- Lazy initialization.
- Remote object access.
- Caching.
- Logging and monitoring.

> Remember: Proxy = Control access to an object.



