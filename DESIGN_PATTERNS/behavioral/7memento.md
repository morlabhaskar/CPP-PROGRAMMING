# Memento Pattern

Memento Pattern captures an object's internal state so that it can be restored later without exposing its internal implementation.

#### Real-world example: Text Editor Undo

Imagine you are editing a document.

**You type:**

1. Hello
2. Hello World
3. Hello World C++

If you make a mistake, you can undo the changes and restore an earlier version.

### Code

```cpp
#include <iostream>
#include <string>
using namespace std;

// Memento
class Memento
{
    private:
        string text;
    
    public:
        Memento(string t) : text(t) {}
    
        string getText()
        {
            return text;
        }
};

// Originator
class Editor
{
    private:
        string text;

    public:
        void write(string value)
        {
            text = value;
        }

        Memento save()
        {
            return Memento(text);
        }

        void restore(Memento m)
        {
            text = m.getText();
        }

        void display()
        {
            cout << "Document: " << text << endl;
        }
};

int main()
{
    Editor editor;

    editor.write("Hello");
    Memento backup = editor.save();

    editor.write("Hello World");
    editor.display();

    // Restore previous state
    editor.restore(backup);

    editor.display();

    return 0;
}
```

### Output

```text
Document: Hello World
Document: Hello
```

### How does it work?

1. Originator contains the original object state.
2. Memento stores a snapshot of that state.
3. save() creates a snapshot.
4. restore() restores the saved state.
5. The original object can return to an earlier condition.

### When to use:

- Undo and redo systems.
- Document editing.
- Game save points.
- Application state restoration.
- Transaction rollback.

> Remember: Memento = Save and restore an object's previous state.

