% Load the family tree facts and rules
:- [family_tree].

% ---------- Sample Queries ----------

% 1. Children of John
% Expected: Child = mary ; Child = mark.
?- child_of(Child, john).

% 2. Are Mary and Mark siblings?
% Expected: true.
?- sibling(mary, mark).

% 3. Is John the grandparent of Alice?
% Expected: true.
?- grandparent(john, alice).

% 4. Is Susan the grandparent of Bob?
% Expected: true.
?- grandparent(susan, bob).

% 5. Are Alice and David cousins?
% Expected: true.
?- cousin(alice, david).

% 6. Is Sophia a descendant of John?
% Expected: true.
?- descendant(sophia, john).

% 7. Is Jack a descendant of Susan?
% Expected: true.
?- descendant(jack, susan).

% 8. List all descendants of John
% Expected: 
% X = mary ;
% X = mark ;
% X = alice ;
% X = bob ;
% X = david ;
% X = emma ;
% X = sophia ;
% X = jack.
?- descendant(X, john).
