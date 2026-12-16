# Composite Pattern

Composite Pattern allows you to treat individual objects and groups of objects uniformly.

It is commonly used to represent hierarchical tree structures.

Real-world example: File System

Imagine a computer file system.

It contains:
- Files
- Folders

A folder can contain multiple files and other folders.

You can perform operations on both files and folders through a common interface.

### Code 

```cpp
#include <iostream>
#include <vector>
using namespace std;

// Common interface
class FileSystem
{
public:
    virtual void show() = 0;
    virtual ~FileSystem() {}
};

// Leaf
class File : public FileSystem
{
private:
    string name;

public:
    File(string n)
    {
        name = n;
    }

    void show() override
    {
        cout << "File: " << name << endl;
    }
};

// Composite
class Folder : public FileSystem
{
private:
    string name;

    vector<FileSystem*> items;

public:
    Folder(string n)
    {
        name = n;
    }

    void add(FileSystem* item)
    {
        items.push_back(item);
    }

    void show() override
    {
        cout << "Folder: " << name << endl;

        for(FileSystem* item : items)
        {
            item->show();
        }
    }
};

int main()
{
    File file1("Document.txt");
    File file2("Image.png");

    Folder folder("MyFolder");

    folder.add(&file1);
    folder.add(&file2);

    folder.show();

    return 0;
}
```

### Output

```text
Folder: MyFolder
File: Document.txt
File: Image.png
```

### How does it work?

1. FileSystem defines a common interface.
2. File represents an individual object (Leaf).
3. Folder represents a group of objects (Composite).
4. Folder stores multiple FileSystem objects.
5. Both files and folders can be handled through the same interface.

### When to use:

- File systems.
- Organization hierarchies.
- UI component trees.
- Menu structures.
- Nested mathematical expressions.

> Remember: Composite = Treat individual objects and groups uniformly.



