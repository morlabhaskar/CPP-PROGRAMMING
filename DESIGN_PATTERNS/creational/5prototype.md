# Prototype Pattern

Prototype creates new objects by copying an existing object rather than creating them from scratch.

#### Real-world example: Document Cloning

Imagine you have an existing document containing:
- Title
- Author
- Content

You want to create another document with the same initial information but a different title.

Instead of initializing everything again, clone the existing document.

### Code

```cpp
#include <iostream>
using namespace std;

class Document
{
    public:
        string title;
        string author;
        string content;
        Document(string t, string a, string c)
        {
            title = t;
            author = a;
            content = c;
        }
        // Clone existing object
        Document* clone()
        {
            return new Document(*this);
        }
        void display()
        {
            cout << "Title: " << title << endl;
            cout << "Author: " << author << endl;
            cout << "Content: " << content << endl;
        }
};

int main()
{
    // Original document
    Document original(
        "C++ Programming",
        "John",
        "Learning C++ concepts"
    );
    // Clone document
    Document* copy = original.clone();

    // Modify cloned object
    copy->title = "Advanced C++";

    cout << "Original Document:" << endl;
    original.display();

    cout << endl;

    cout << "Cloned Document:" << endl;
    copy->display();

    delete copy;

    return 0;
}
```

### Output

```text
Original Document:
Title: C++ Programming
Author: John
Content: Learning C++ concepts

Cloned Document:
Title: Advanced C++
Author: John
Content: Learning C++ concepts
```

#### How does it work?

1. Create an original object.
2. Implement a clone() method.
3. Copy the existing object's properties.
4. Modify the cloned object independently.

#### When to use:

- Document duplication.
- Game character cloning.
- Configuration templates.
- Copying predefined objects.