# Flyweight Pattern

Flyweight Pattern reduces memory consumption by sharing common data between multiple objects instead of storing duplicate copies.

#### Real-world example: Text Editor

Imagine a document containing thousands of characters.

Many characters are repeated.

Instead of storing identical font information separately for every character, we can share common font data.

# Code 

```cpp
#include <iostream>
#include <map>
using namespace std;

// Flyweight
class CharacterStyle
{
    private:
        string font;
        int size;
    
    public:
        CharacterStyle(string f, int s)
        {
            font = f;
            size = s;
    
            cout << "Creating Font: " << font << endl;
        }
    
        void display(char character, int position)
        {
            cout << "Character: " << character
                 << ", Position: " << position
                 << ", Font: " << font
                 << ", Size: " << size << endl;
        }
};

// Flyweight Factory
class StyleFactory
{
    private:
        map<string, CharacterStyle*> styles;

    public:
        CharacterStyle* getStyle(string font, int size)
        {
            string key = font + to_string(size);

            if(styles.find(key) == styles.end())
            {
                styles[key] = new CharacterStyle(font, size);
            }

            return styles[key];
        }

        ~StyleFactory()
        {
            for(auto item : styles)
            {
                delete item.second;
            }
        }
};

int main()
{
    StyleFactory factory;

    CharacterStyle* style1 =
        factory.getStyle("Arial", 12);

    CharacterStyle* style2 =
        factory.getStyle("Arial", 12);

    CharacterStyle* style3 =
        factory.getStyle("Times", 14);

    style1->display('A', 1);
    style2->display('B', 2);
    style3->display('C', 3);

    cout << boolalpha;
    cout << "Shared Object: "
         << (style1 == style2) << endl;

    return 0;
}
```

# Output

```text
Creating Font: Arial
Creating Font: Times
Character: A, Position: 1, Font: Arial, Size: 12
Character: B, Position: 2, Font: Arial, Size: 12
Character: C, Position: 3, Font: Times, Size: 14
Shared Object: true
```

> Notice that Arial, 12 is created only once and shared by two characters.

### How does it work?

1. Identify common data between objects.
2. Store common data in Flyweight objects.
3. Maintain a factory to manage shared objects.
4. Reuse existing objects when matching data is requested.
5. Pass unique data separately when needed.

### When to use:

- Text editors.
- Game development.
- Large graphical applications.
- Repeated objects with shared properties.
- Memory-constrained applications.

> Remember: Flyweight = Share common data to save memory.


### Comparison of all seven Structural Patterns

| # | Design Pattern | Main Purpose | Real-world Example |
| :- | :--- | :--- | :--- |
| **1** | **Adapter** | Convert interfaces | Plug adapter |
| **2** | **Proxy**  | Control access | Security guard |
| **3** | **Decorator Factory** | Add functionality | Pizza toppings |
| **4** | **Bridge** | Separate abstraction and implementation | Remote and TV |
| **5** | **Composite** | Manage tree structures | Files and folders |
| **6** | **Facade** | Simplify complex systems | Car dashboard |
| **7** | **Flyweight** | Share common data | Text editor fonts |


